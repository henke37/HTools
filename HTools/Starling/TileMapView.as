package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.*;
	import starling.utils.MatrixUtil;
	
	import flash.geom.*;
	
	/** A tilemap that shows a matrix of tiles on the screen
	
		<p>Warning: Rotation of the TileMapView is not supported. That includes inherited rotations.</p>
	*/
	
	public class TileMapView extends Sprite {
		
		private var tileSet:TileSet;
		
		private var tileMap:ITileMap;
		
		private var tiles:Vector.<TileDisplay>;
		private var tilesHolder:Sprite;
		
		/** Measured in pixels */
		private var viewportWidth:Number;
		/** Measured in pixels */
		private var viewportHeight:Number;
		
		/** The offset of the rendered tilemap, measured from the left side of the tilemap.
		Measured in pixels */
		public var viewportX:Number;
		/** The offset of the rendered tilemap, measured from the top side of the tilemap.
		Measured in pixels */
		public var viewportY:Number;

		public function TileMapView(tileSet:TileSet,tileMap:ITileMap,viewportWidth:Number,viewportHeight:Number,displayClass:Class=null) {
			if(!tileSet) throw new ArgumentError("tileSet can't be null!");
			if(!tileSet.uploaded) throw new ArgumentError("tileSet must be uploaded!");
			this.tileSet=tileSet;
			
			if(!tileMap) throw new ArgumentError("tileMap can't be null!");
			this.tileMap=tileMap;
			
			this.viewportWidth=viewportWidth;
			this.viewportHeight=viewportHeight;
			
			if("clipRect" in this) {
				this["clipRect"]=new Rectangle(0,0,viewportWidth,viewportHeight);
			}
			
			if(viewportXMax<0 || viewportYMax<0) throw new RangeError("Viewport is larger than the entire map!");
			
			viewportX=0;
			viewportY=0;
			
			
			if(!displayClass) displayClass=TileDisplay;
			spawnTiles(displayClass);
		}
		
		/** Updates the display to match the current state of the tilemap */
		public function draw():void {
			
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			
			const tileWidth:Number=tileSet.tileWidth;
			const tileHeight:Number=tileSet.tileHeight;
			
			const startX:int=viewportX/tileWidth;
			const startY:int=viewportY/tileHeight;
			const endX:int=startX+tilesX;
			const endY:int=startY+tilesY;
			
			tilesHolder.x=-viewportX%tileSet.tileWidth;
			tilesHolder.y=-viewportY%tileSet.tileHeight;
			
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
		public function get viewportXMax():Number { return (tileMap.width-1)*tileSet.tileWidth-viewportWidth; }
		/** The largest legal value possible for the viewportY property.*/
		public function get viewportYMax():Number { return (tileMap.height-1)*tileSet.tileHeight-viewportHeight; }
		
		/** The number of tiles that are at least partialy displayed on the x axis */
		public function get tilesY():uint { return Math.ceil(viewportHeight/tileSet.tileHeight)+1; }
		/** The number of tiles that are at least partialy displayed on the y axis */
		public function get tilesX():uint { return Math.ceil(viewportWidth/tileSet.tileWidth)+1; }
		
		private function spawnTiles(displayClass:Class):void {
			
			tilesHolder=new Sprite();
			addChild(tilesHolder);			
			
		
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			const tilesC:uint=tilesY*tilesX;
			tiles=new Vector.<TileDisplay>(tilesC,true);
			
			for(var yTilePos:uint=0;yTilePos<tilesY;++yTilePos) {
				var yPos:Number=yTilePos*tileSet.tileHeight;
			
				for(var xTilePos:uint=0;xTilePos<tilesX;++xTilePos) {
					var xPos:Number=xTilePos*tileSet.tileWidth;
					
					var tile:TileDisplay=new displayClass(tileSet);
					tile.x=xPos;
					tile.y=yPos;
					
					tiles[xTilePos+yTilePos*tilesX]=tile;
					tilesHolder.addChild(tile);
				}
			}
		}
		
		/** Converts a x position in pixels to tiles
		@param xPos The x position measured in the coordinate system of the view
		@return The x position measured in tiles on the tilemap*/
		public function xPosToTilePos(xPos:Number):int {
			return (xPos-viewportX)/tileSet.tileWidth;
		}
		/** Converts an y position in pixels to tiles 
		@param yPos The y position measured in the coordinate system of the view
		@return The y position measured in tiles on the tilemap*/
		public function yPosToTilePos(yPos:Number):int {
			return (yPos-viewportY)/tileSet.tileHeight;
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
			var viewportTileXPos:int=localPoint.x/tileSet.tileWidth;
			var viewportTileYPos:int=localPoint.y/tileSet.tileHeight;
			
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
	}
	
}
