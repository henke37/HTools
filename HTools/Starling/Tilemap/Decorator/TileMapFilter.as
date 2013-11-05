package HTools.Starling.Tilemap.Decorator {
	
	public class TileMapFilter implements ITileMap {

		public tilemap:ITileMap;
		
		public var minTileId:uint;
		public var maxTileId:uint;
		
		public function TileMapFilter() {
			// constructor code
		}
		
		public function get width():uint { return tilemap.width; }
		public function get height():uint { return tilemap.height; }
		
		public function tileAt(x:int,y:int):TileData {
			var tile:TileData=tilemap.tileAt(x,y);
			if(tile.tileId<minTileId ||tile.tileId > maxTileId) return null;
			return tile;
		}
		
		public function setTile(x:int,y:int,tile:TileData):void {
			tilemap.setTile(x,y,tile);
		}

	}
	
}
