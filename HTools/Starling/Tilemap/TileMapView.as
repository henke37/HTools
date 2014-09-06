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
		
		private var tileSet:TileSet;
		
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
		
		private var _zoomX:Number;
		private var _zoomY:Number;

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
			this.tileSet=tileSet;
			
			if(!tileMap) throw new ArgumentError("tileMap can't be null!");
			this.tileMap=tileMap;
			
			this.viewportWidth=viewportWidth;
			this.viewportHeight=viewportHeight;
			
			this._zoomX=zoomX;
			this._zoomY=zoomY;
			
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
			spawnTiles();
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
			
			spawnTiles();
		}
		
		/** The zoom level on the x axis. */
		public function get zoomX():Number { return _zoomX; }
		/** The zoom level on the y axis. */
		public function get zoomY():Number { return _zoomY; }
		
		public function set zoomX(zx:Number):void {
			setZoom(zx,_zoomY);
		}
		public function set zoomY(zy:Number):void {
			setZoom(_zoomX,zy);
		}
		
		/** Sets the zoom level of the viewport
		@param zoomX The x zoom level
		@param zoomY The y zoom level */
		public function setZoom(zx:Number,zy:Number):void {
			_zoomX=zx;
			_zoomY=zy;
			
			spawnTiles();
		}
		
		public function changeTileSet(tileSet:TileSet):void {
			this.tileSet=tileSet;
			
		}
		
		/** Updates the display to match the current state of the tilemap */
		public function draw():void {
			
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			
			const tileWidth:Number=tileSet.tileWidth;
			const tileHeight:Number=tileSet.tileHeight;
			
			const startX:int=viewportX*_zoomX/tileWidth;
			const startY:int=viewportY*_zoomY/tileHeight;
			const endX:int=startX+tilesX;
			const endY:int=startY+tilesY;
			
			tilesHolder.x=-(viewportX*_zoomX*_zoomX)%(tileSet.tileWidth*_zoomX);
			tilesHolder.y=-(viewportY*_zoomY*_zoomY)%(tileSet.tileHeight*_zoomY);
			
			for(var tilemapY:uint=startY, viewportTileYPos:uint=0;viewportTileYPos<tilesY;tilemapY++,viewportTileYPos++) {
				for(var tilemapX:uint=startX, viewportTileXPos:uint=0;viewportTileXPos<tilesX;tilemapX++,viewportTileXPos++) {
					
					var tileIndex:uint=viewportTileXPos+viewportTileYPos*tilesX;
					var tile:TileDisplay=tiles[tileIndex];
					
					var tileData:TileData=tileMap.tileAt(tilemapX,tilemapY);
					tile.applyTileData(tileData);
				}
			}
		}
		
		/** The largest legal value possible for the viewportX property.*/
		public function get viewportXMax():Number { return (tileMap.width)*tileSet.tileWidth-viewportWidth; }
		/** The largest legal value possible for the viewportY property.*/
		public function get viewportYMax():Number { return (tileMap.height)*tileSet.tileHeight-viewportHeight; }
		
		/** The number of tiles that are at least partialy displayed on the x axis */
		public function get tilesX():uint { return Math.ceil(viewportWidth/_zoomX/tileSet.tileWidth)+1; }
		/** The number of tiles that are at least partialy displayed on the y axis */
		public function get tilesY():uint { return Math.ceil(viewportHeight/_zoomY/tileSet.tileHeight)+1; }
		
		private function spawnTiles():void {
			
			if(tilesHolder) {
				tilesHolder.removeChildren();
			} else {
				tilesHolder=new Sprite();
				addChild(tilesHolder);
			}			
		
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			const tilesC:uint=tilesY*tilesX;
			tiles=new Vector.<TileDisplay>(tilesC,true);
			
			for(var yTilePos:uint=0;yTilePos<tilesY;++yTilePos) {
				var yPos:Number=yTilePos*tileSet.tileHeight*_zoomY;
			
				for(var xTilePos:uint=0;xTilePos<tilesX;++xTilePos) {
					var xPos:Number=xTilePos*tileSet.tileWidth*_zoomX;
					
					var tile:TileDisplay=new displayClass(tileSet);
					tile.x=xPos;
					tile.y=yPos;
					tile.scaleX=_zoomX;
					tile.scaleY=_zoomY;
					
					tiles[xTilePos+yTilePos*tilesX]=tile;
					tilesHolder.addChild(tile);
				}
			}
		}
		
		/** Converts a x position in pixels to tiles
		@param xPos The x position measured in the coordinate system of the view
		@return The x position measured in tiles on the tilemap*/
		public function xPosToTilePos(xPos:Number):int {
			return (xPos+viewportX)/_zoomX/tileSet.tileWidth;
		}
		/** Converts an y position in pixels to tiles 
		@param yPos The y position measured in the coordinate system of the view
		@return The y position measured in tiles on the tilemap*/
		public function yPosToTilePos(yPos:Number):int {
			return (yPos+viewportY)/_zoomY/tileSet.tileHeight;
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
			
			const tilesX:int=this.tilesX;
			const tilesY:int=this.tilesY;
			
			
			//Optimized version that jumps directly to the correct tile instead of doing a linear search
			var viewportTileXPos:int=localPoint.x/_zoomX/tileSet.tileWidth;
			var viewportTileYPos:int=localPoint.y/_zoomY/tileSet.tileHeight;
			
			if(viewportTileXPos<0 || viewportTileXPos>=tilesX) return null;
			if(viewportTileYPos<0 || viewportTileYPos>=tilesY) return null;
			
			var tileIndex:uint=viewportTileXPos+viewportTileYPos*tilesX;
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
			
			const offsetX:Number=viewportX* _zoomX * _zoomX;
			const offsetY:Number=viewportY* _zoomY * _zoomY;
			
			const tileWidth:int=tileSet.tileWidth;
			const tileHeight:int=tileSet.tileHeight;
			
			const tileXStart:int=offsetX/tileWidth;
			var tileXEnd:int=tileXStart+tilesX;
			if(tileXEnd>tileMap.width) tileXEnd=tileMap.width;;
			
			const tileYStart:int=offsetY/tileHeight;
			var tileYEnd:int=tileYStart+tilesY;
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
				var yPos:Number=yBase+tileY*tileHeight*_zoomY;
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
				var xPos:Number=xBase+tileX*tileWidth*_zoomX;
				g.moveTo(xPos,0);
				g.lineTo(xPos,yMax);
			}
		}
	}
	
}
