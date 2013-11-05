package HTools.Starling.Tilemap.Decorator {
	
	import HTools.Starling.Tilemap.*;
	
	public class TileMapMerger implements ITileMap {
		
		public var tilemaps:Vector.<ITileMap>;
		
		public var masterIndex:uint=0;

		public function TileMapMerger(tilemaps:Vector.<ITileMap>=null) {
			tilemaps||=new Vector.<ITileMap>();
			this.tilemaps=tilemaps;
		}
		
		public function tileAt(x:int,y:int):TileData {
			var tile:TileData;
			for each(var map:ITileMap in tilemaps) {
				if(!map) continue;
				tile=map.tileAt(x,y);
				if(tile) return tile;
			}
			return null;
		}
		
		public function get width():uint { return tilemaps[masterIndex].width; }
		public function get height():uint { return tilemaps[masterIndex].height; }
		
		public function setTile(x:int,y:int,tile:TileData):void {
			tilemaps[masterIndex].setTile(x,y,tile);
		}

	}
	
}
