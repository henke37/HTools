package HTools.Starling.Tilemap.Decorator {
	
	import HTools.Starling.Tilemap.*;
	
	public class OffsetTilemapDecorator implements ITileMap {
		
		public var map:ITileMap;
		
		public var xOffset:int;
		public var yOffset:int;

		public function OffsetTilemapDecorator(map:ITileMap) {
			this.map=map;
		}
		
		public function tileAt(x:int,y:int):TileData {
			x-=xOffset;
			y-=yOffset;
			return map.tileAt(x,y);
		}
		
		public function setTile(x:int,y:int,tile:TileData):void {
			x-=xOffset;
			y-=yOffset;
			map.setTile(x,y,tile);
		}
		
		public function get width():uint { return map.width; }
		public function get height():uint { return map.height; }

	}
	
}
