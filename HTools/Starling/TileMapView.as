package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.*;
	import flash.geom.Rectangle;
	
	/** A tilemap that shows a matrix of tiles on the screen */
	
	public class TileMapView extends Sprite {
		
		private var tileSet:TileSet;
		
		private var tileMap:TileMap;
		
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

		public function TileMapView(tileSet:TileSet,tileMap:TileMap,viewportWidth:Number,viewportHeight:Number) {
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
			
			spawnTiles();
		}
		
		/** Updates the display to match the current state of the tilemap */
		public function draw():void {
			
			const tileWidth:Number=tileSet.tileWidth;
			const tileHeight:Number=tileSet.tileHeight;
			
			const startX:Number=viewportX;
			const startY:Number=viewportY;
			const endX:Number=viewportX+viewportWidth;
			const endY:Number=viewportY+viewportHeight;
			
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			
			tilesHolder.x=-viewportX%tileSet.tileWidth;
			tilesHolder.y=-viewportY%tileSet.tileHeight;
			
			for(var yPos:Number=startY, viewportTileYPos:uint=0;viewportTileYPos<tilesY;yPos+=tileHeight,viewportTileYPos++) {
				var yTilePos:uint=yPosToTilePos(yPos);
				for(var xPos:Number=startX, viewportTileXPos:uint=0;viewportTileXPos<tilesX;xPos+=tileHeight,viewportTileXPos++) {
					var xTilePos:uint=xPosToTilePos(xPos);
					
					var tileIndex:uint=viewportTileXPos+viewportTileYPos*tilesX;
					var tile:TileDisplay=tiles[tileIndex];
					
					var tileData:TileData=tileMap.tileAt(xTilePos,yTilePos);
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
		
		private function spawnTiles():void {
			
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
					
					var tile:TileDisplay=new TileDisplay(tileSet);
					tile.x=xPos;
					tile.y=yPos;
					
					tiles[xTilePos+yTilePos*tilesX]=tile;
					tilesHolder.addChild(tile);
				}
			}
		}
		
		/** Converts a x position in pixels to tiles */
		public function xPosToTilePos(xPos:Number):uint {
			return xPos/tileSet.tileWidth;
		}
		/** Converts an y position in pixels to tiles */
		public function yPosToTilePos(yPos:Number):uint {
			return yPos/tileSet.tileHeight;
		}

	}
	
}
