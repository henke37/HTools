package HTools.Starling.Tilemap {
	
	import starling.display.*;
	import starling.textures.*;
	import starling.utils.MatrixUtil;
	
	import flash.geom.*;
	import flash.display.Graphics;
	
	/** A tilemap that shows a matrix of tiles on the screen
	
		<p>Warning: Rotation of the TileMapView is not supported. That includes inherited rotations. Skewing is outright out.</p>
	*/
	
	public class TileMapView extends Sprite {
		
		private var _tileSet:TileSet;
		
		public var tileMap:ITileMap;
		
		private var tiles:Vector.<TileDisplay>;
		private var tilesHolder:Sprite;
		
		/** Measured in pixels */
		private var viewportWidth:Number;
		/** Measured in pixels */
		private var viewportHeight:Number;
		
		private var displayClass:Class;
		
		/** The offset of the rendered tilemap, measured from the left side of the tilemap.
		Measured in pixels */
		public var viewportX:Number;
		/** The offset of the rendered tilemap, measured from the top side of the tilemap.
		Measured in pixels */
		public var viewportY:Number;
		
		private var _minZoomX:Number;
		private var _minZoomY:Number;
		
		private var _currentZoomX:Number;
		private var _currentZoomY:Number;

		/** Creates a new TileMapView
		@param tileSet The tile set to use
		@param tileMap The tile map to display
		@param viewportWidth How wide the viewport should be, in pixels
		@param viewportHeight How high the viewport should be, in pixels
		@param zoomX The x zoom level
		@param zoomY The y zoom level 
		@param displayClass The class used to display individual tiles
		*/
		public function TileMapView(tileSet:TileSet,tileMap:ITileMap,viewportWidth:Number,viewportHeight:Number,zoomX:Number=1,zoomY:Number=1,displayClass:Class=null) {
			if(!tileSet) throw new ArgumentError("tileSet can't be null!");
			if(!tileSet.uploaded) throw new ArgumentError("tileSet must be uploaded!");
			this._tileSet=tileSet;
			
			if(!tileMap) throw new ArgumentError("tileMap can't be null!");
			this.tileMap=tileMap;
			
			this.viewportWidth=viewportWidth;
			this.viewportHeight=viewportHeight;
			
			this._minZoomX=zoomX;
			this._minZoomY=zoomY;
			
			this._currentZoomX=zoomX;
			this._currentZoomY=zoomY;
			
			if("clipRect" in this) {
				this["clipRect"]=new Rectangle(0,0,viewportWidth,viewportHeight);
			}
			
			if(viewportXMax<0 || viewportYMax<0) throw new RangeError("Viewport is larger than the entire map!");
			
			viewportX=0;
			viewportY=0;
			
			
			if(!displayClass) {
				this.displayClass=TileDisplay;
			} else {
				this.displayClass=displayClass;
			}
			spawnNewTilesSetup();
		}
		
		/** Sets the width and height of the viewport
		@param width The width, in pixels
		@param height The height, in pixels
		*/
		public function setSize(width:Number,height:Number):void {
			//set the viewport size
			viewportWidth=width;
			viewportHeight=height;
			
			if("clipRect" in this) {
				this["clipRect"]=new Rectangle(0,0,viewportWidth,viewportHeight);
			}
			
			spawnNewTilesSetup();
		}
		
		/** The current zoom level on the x axis. */
		public function get currentZoomX():Number { return _currentZoomX; }
		/** The current zoom level on the y axis. */
		public function get currentZoomY():Number { return _currentZoomY; }
		
		public function set currentZoomX(zx:Number):void {
			setCurrentZoom(zx,_currentZoomY);
		}
		public function set currentZoomY(zy:Number):void {
			setCurrentZoom(_currentZoomX,zy);
		}
		
		/** Sets the current zoom level of the viewport
		@param zoomX The x zoom level
		@param zoomY The y zoom level */
		public function setCurrentZoom(zx:Number,zy:Number):void {
			if(zx<_minZoomX) throw new RangeError("Tried to zoom bellow the x minimum!");
			if(zy<_minZoomY) throw new RangeError("Tried to zoom bellow the y minimum!");
			_currentZoomX=zx;
			_currentZoomY=zy;
			
			updateTilesSetup();
		}
		
		/** The minimum zoom level on the x axis. */
		public function get minZoomX():Number { return _minZoomX; }
		/** The minimum zoom level on the y axis. */
		public function get minZoomY():Number { return _minZoomY; }
		
		public function set minZoomX(zx:Number):void {
			setMinZoom(zx,_minZoomY);
		}
		public function set minZoomY(zy:Number):void {
			setMinZoom(_minZoomX,zy);
		}
		
		/** Sets the minimum zoom level of the viewport
		@param zoomX The x zoom level
		@param zoomY The y zoom level */
		public function setMinZoom(zx:Number,zy:Number):void {
			_minZoomX=zx;
			_minZoomY=zy;
			
			spawnNewTilesSetup();
		}
		
		public function set tileSet(tileSet:TileSet):void {
			const oldTs:TileSet=_tileSet;
			if(_tileSet==tileSet) return;
			this._tileSet=tileSet;
			
			//no dimension change, means that we won't need to rebuild the tiledisplays
			if(oldTs.tileHeight==tileSet.tileHeight && oldTs.tileWidth==tileSet.tileWidth) {
				updateTilesSetup();
			} else {
				spawnNewTilesSetup();
			}
		}
		
		/** Updates the display to match the current state of the tilemap */
		public function draw():void {
			
			const visibleTilesX:uint=this.visibleTilesX;
			const visibleTilesY:uint=this.visibleTilesY;
			
			const tileWidth:Number=_tileSet.tileWidth;
			const tileHeight:Number=_tileSet.tileHeight;
			
			const startX:int=viewportX*_currentZoomX/tileWidth;
			const startY:int=viewportY*_currentZoomY/tileHeight;
			const endX:int=startX+visibleTilesX;
			const endY:int=startY+visibleTilesY;
			
			tilesHolder.x=-(viewportX*_currentZoomX*_currentZoomX)%(_tileSet.tileWidth*_currentZoomX);
			tilesHolder.y=-(viewportY*_currentZoomY*_currentZoomY)%(_tileSet.tileHeight*_currentZoomY);
			
			for(var tilemapY:uint=startY, viewportTileYPos:uint=0;viewportTileYPos<visibleTilesY;tilemapY++,viewportTileYPos++) {
				for(var tilemapX:uint=startX, viewportTileXPos:uint=0;viewportTileXPos<visibleTilesX;tilemapX++,viewportTileXPos++) {
					
					var tileIndex:uint=viewportTileXPos+viewportTileYPos*totalTilesX;
					var tile:TileDisplay=tiles[tileIndex];
					
					var tileData:TileData=tileMap.tileAt(tilemapX,tilemapY);
					tile.applyTileData(tileData);
				}
			}
		}
		
		/** The largest legal value possible for the viewportX property.*/
		public function get viewportXMax():Number { return (tileMap.width)*_tileSet.tileWidth-viewportWidth; }
		/** The largest legal value possible for the viewportY property.*/
		public function get viewportYMax():Number { return (tileMap.height)*_tileSet.tileHeight-viewportHeight; }
		
		/** The number of tiles that are at least partialy displayed on the x axis */
		public function get visibleTilesX():uint { return Math.ceil(viewportWidth/_currentZoomX/_tileSet.tileWidth)+1; }
		/** The number of tiles that are at least partialy displayed on the y axis */
		public function get visibleTilesY():uint { return Math.ceil(viewportHeight/_currentZoomY/_tileSet.tileHeight)+1; }
		
		
		public function get totalTilesX():uint { return Math.ceil(viewportWidth/_minZoomX/_tileSet.tileWidth)+1; }
		public function get totalTilesY():uint { return Math.ceil(viewportHeight/_minZoomY/_tileSet.tileHeight)+1; }
		
		private function updateTilesSetup():void {

			const totalTilesX:uint=this.totalTilesX;
			const totalTilesY:uint=this.totalTilesY;
			const visibleTilesX:uint=this.visibleTilesX;
			const visibleTilesY:uint=this.visibleTilesY;
			const tilesC:uint=totalTilesY*totalTilesX;
			
			for(var yTilePos:uint=0;yTilePos<totalTilesY;++yTilePos) {
				var yPos:Number=yTilePos*_tileSet.tileHeight*_currentZoomY;
			
				for(var xTilePos:uint=0;xTilePos<totalTilesX;++xTilePos) {
					var xPos:Number=xTilePos*_tileSet.tileWidth*_currentZoomX;
					
					var tile:TileDisplay=tiles[xTilePos+yTilePos*totalTilesX];
					tile.tileSet=_tileSet;
					tile.x=xPos;
					tile.y=yPos;
					tile.scaleX=_currentZoomX;
					tile.scaleY=_currentZoomY;
					tile.visible=yTilePos<visibleTilesY && xTilePos<visibleTilesX;
				}
			}
		}
		
		private function spawnNewTilesSetup():void {
			
			if(tilesHolder) {
				tilesHolder.removeChildren();
			} else {
				tilesHolder=new Sprite();
				addChild(tilesHolder);
			}			
		
			const tilesY:uint=this.totalTilesY;
			const tilesX:uint=this.totalTilesX;
			const tilesC:uint=tilesY*tilesX;
			tiles=new Vector.<TileDisplay>(tilesC,true);
			
			for(var yTilePos:uint=0;yTilePos<tilesY;++yTilePos) {
				var yPos:Number=yTilePos*_tileSet.tileHeight*_currentZoomY;
			
				for(var xTilePos:uint=0;xTilePos<tilesX;++xTilePos) {
					var xPos:Number=xTilePos*_tileSet.tileWidth*_currentZoomX;
					
					var tile:TileDisplay=new displayClass(_tileSet);
					tile.x=xPos;
					tile.y=yPos;
					tile.scaleX=_currentZoomX;
					tile.scaleY=_currentZoomY;
					
					tiles[xTilePos+yTilePos*totalTilesX]=tile;
					tilesHolder.addChild(tile);
				}
			}
		}
		
		/** Converts a x position in pixels to tiles
		@param xPos The x position measured in the coordinate system of the view
		@return The x position measured in tiles on the tilemap*/
		public function xPosToTilePos(xPos:Number):int {
			return (xPos+viewportX)/_currentZoomX/_tileSet.tileWidth;
		}
		/** Converts an y position in pixels to tiles 
		@param yPos The y position measured in the coordinate system of the view
		@return The y position measured in tiles on the tilemap*/
		public function yPosToTilePos(yPos:Number):int {
			return (yPos+viewportY)/_currentZoomY/_tileSet.tileHeight;
		}
		
		/** Looks up the TileData at a spot in the tilemap displayed by the view
		@param xPos The x position measured in the coordinate system of the view
		@param yPos The y position measured in the coordinate system of the view
		@return The TileData for the position in the tilemap */
		public function tileAtPos(xPos:Number,yPos:Number):TileData {
			const tileX:int=xPosToTilePos(xPos);
			const tileY:int=yPosToTilePos(yPos);
			return tileMap.tileAt(tileX,tileY);
		}
		
		private static var scratchMatrix:Matrix=new Matrix();
		/** @inheritDoc
		*/
		public override function hitTest(localPoint:Point, forTouch:Boolean=false):DisplayObject {
			if (forTouch && (!visible || !touchable)) {
				return null;
			}
			
			const tilesX:int=this.visibleTilesX;
			const tilesY:int=this.visibleTilesY;
			
			
			//Optimized version that jumps directly to the correct tile instead of doing a linear search
			var viewportTileXPos:int=localPoint.x/_currentZoomX/_tileSet.tileWidth;
			var viewportTileYPos:int=localPoint.y/_currentZoomY/_tileSet.tileHeight;
			
			if(viewportTileXPos<0 || viewportTileXPos>=visibleTilesX) return null;
			if(viewportTileYPos<0 || viewportTileYPos>=visibleTilesY) return null;
			
			var tileIndex:uint=viewportTileXPos+viewportTileYPos*totalTilesX;
			var tile:TileDisplay=tiles[tileIndex];
			
			
			getTransformationMatrix(tile, scratchMatrix);                
			MatrixUtil.transformCoords(scratchMatrix, localPoint.x, localPoint.y, localPoint);
			
			return tile.hitTest(localPoint, forTouch);
		}
		
		/** @inheritDoc */ 
		public override function getBounds(targetSpace:DisplayObject, resultRect:Rectangle=null):Rectangle {
			//another optimization trick to avoid itterating the children
			return getClipRect(targetSpace, resultRect);
		}
		
		/** Draws a grid aligned to the displayed tilemap
		@param g The Graphics object to draw on
		*/
		public function drawGrid(g:Graphics,majorColor:uint=0,majorInterval:uint=1,minorColor:uint=0,minorInterval:uint=1):void {
			g.clear();
			
			const offsetX:Number=viewportX* _currentZoomX * _currentZoomX;
			const offsetY:Number=viewportY* _currentZoomY * _currentZoomY;
			
			const tileWidth:int=_tileSet.tileWidth;
			const tileHeight:int=_tileSet.tileHeight;
			
			const tileXStart:int=viewportX*_currentZoomX/tileWidth;
			var tileXEnd:int=tileXStart+visibleTilesX;
			if(tileXEnd>tileMap.width) tileXEnd=tileMap.width;;
			
			const tileYStart:int=viewportY*_currentZoomY/tileHeight;
			var tileYEnd:int=tileYStart+visibleTilesY;
			if(tileYEnd>tileMap.height) tileYEnd=tileMap.height;
			
			g.lineStyle(1,0);
			
			const xMax:Number=viewportWidth;
			const yMax:Number=viewportHeight;
			
			const xBase:Number= -offsetX;
			const yBase:Number= -offsetY;
			
			for(var tileY:int=tileYStart;tileY<tileYEnd;++tileY) {
				if(tileY%majorInterval==0) {
					g.lineStyle(1,majorColor);
				} else if(tileY%minorInterval==0) {
					g.lineStyle(1,minorColor);
				} else {
					continue;
				}
				var yPos:Number=yBase+tileY*tileHeight*_currentZoomY;
				g.moveTo(0,yPos);
				g.lineTo(xMax,yPos);
			}
			
			for(var tileX:int=tileXStart;tileX<tileXEnd;++tileX) {
				if(tileX%majorInterval==0) {
					g.lineStyle(1,majorColor);
				} else if(tileX%minorInterval==0) {
					g.lineStyle(1,minorColor);
				} else {
					continue;
				}
				var xPos:Number=xBase+tileX*tileWidth*_currentZoomX;
				g.moveTo(xPos,0);
				g.lineTo(xPos,yMax);
			}
		}
	}
	
}
