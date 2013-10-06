package HTools.Starling {
	
	public class TileMapMerger implements ITileMap {
		
		public var tilemaps:Vector.<ITileMap>;

		public function TileMapMerger(tilemaps:Vector.<ITileMap>=null) {
			tilemaps||=new Vector.<ITileMap>();
			this.tilemaps=tilemaps;
		}
		
		public function tileAt(x:int,y:int):TileData {
			var tile:TileData;
			for each(var map:ITileMap in tilemaps) {
				tile=map.tileAt(x,y);
				if(tile) return tile;
			}
			return null;
		}
		
		public function get width():uint { return tilemaps[0].width; }
		public function get height():uint { return tilemaps[0].height; }
		
		public function setTile(x:int,y,int,tile:TileData):void {
			tilemaps[0].setTile(x,y,tile);
		}

	}
	
}
