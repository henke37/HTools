package HTools.Starling.Tilemap.Decorator {
	import HTools.Starling.Tilemap.*;
	
	public class TilemapFlipper implements ITileMap {
		
		public var map:ITileMap;
		
		public var flipX:Boolean;
		public var flipY:Boolean;

		public function TilemapFlipper(map:ITileMap) {
			this.map=map;
		}
		
		public function get width():uint { return map.width; }
		public function get height():uint { return map.height; }
		
		public function tileAt(x:int,y:int):TileData {
			if(!flipX && !flipY) return map.tileAt(x,y);
			
			if(flipX) {
				x=map.width-x;
			}
			
			if(flipY) {
				y=map.height-y;
			}
			
			var tile:TileData=map.tileAt(x,y);
			tile=tile.clone();
			
			if(flipX) {
				tile.flipX=!tile.flipX;
			}
			
			if(flipY) {
				tile.flipY=!tile.flipY;
			}
			
			return tile;
		}
		public function setTile(x:int,y:int,tile:TileData):void {
			if(!flipX && !flipY) map.setTile(x,y,tile);
			
			if(flipX) {
				x=map.width-x;
			}
			
			if(flipY) {
				y=map.height-y;
			}
			
			tile=tile.clone();
			
			if(flipX) {
				tile.flipX=!tile.flipX;
			}
			
			if(flipY) {
				tile.flipY=!tile.flipY;
			}
			
			map.setTile(x,y,tile);
		}

	}
	
}
