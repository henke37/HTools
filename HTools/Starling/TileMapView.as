package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.*;
	import flash.display.Sprite;
	import flash.display3D.textures.Texture;
	
	/** A tilemap that shows a matrix of tiles on the screen */
	
	public class TileMapView extends Sprite {
		
		private var tileSet:TileSet;
		
		private var tileMap:TileMap;
		
		private var tiles:Vector.<TileDisplay>;
		private var tilesHolder:Sprite;
		
		private var viewportWidth:Number;
		private var viewportHeight:Number;
		
		public var viewportX:Number;
		public var viewportY:Number;

		public function TileMapView(tileSet:TileSet,tileMap:TileMap,viewportWidth:Number,viewportHeight:Number) {
			if(!tileSet) throw new ArgumentError("tileSet can't be null!");
			if(!tileSet.uploaded) throw new ArgumentError("tileSet must be uploaded!");
			this.tileSet=tileSet;
			
			if(!tileMap) throw new ArgumentError("tileMap can't be null!");
			this.tileMap=tileMap;
			
			this.viewportWidth=viewportWidth;
			this.viewportHeight=viewportHeight;
			
			viewportX=0;
			viewportY=0;
			
			spawnTiles();
		}
		
		public function draw():void {
			
			const tileWidth:Number=tileSet.tileWidth;
			const tileHeight:Number=tileSet.tileHeight;
			
			const startX:Number=viewportX;
			const startY:Number=viewportY;
			const endX:Number=viewportX+viewportWidth;
			const endY:Number=viewportY+viewportHeight;
			
			const tilesY:uint=this.tilesY;
			const tilesX:uint=this.tilesX;
			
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
		
		public function get viewportXMax():Number { return tileMap.width*tileSet.tileWidth-viewportWidth; }
		public function get viewportYMax():Number { return tileMap.height*tileSet.tileHeight-viewportHeight; }
		
		public function get tilesY():uint { return Math.ceil(viewportHeight/tileSet.tileHeight)+1; }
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
		
		private function xPosToTilePos(xPos:Number):uint {
			return xPos/tileSet.tileWidth;
		}
		
		private function yPosToTilePos(yPos:Number):uint {
			return yPos/tileSet.tileHeight;
		}

	}
	
}
