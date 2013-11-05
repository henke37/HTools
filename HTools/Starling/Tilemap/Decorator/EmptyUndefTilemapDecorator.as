package HTools.Starling.Tilemap.Decorator {
	
	import HTools.Starling.Tilemap.*;
	
	public class EmptyUndefTilemapDecorator implements ITileMap {
		
		public var map:ITileMap

		public function EmptyUndefTilemapDecorator(map:ITileMap=null) {
			this.map=map;
		}
		
		public function tileAt(x:int,y:int):TileData {
			if(!map) return null;
			if(x<0 || y<0) return null;
			if(x>=map.width) return null;
			if(y>=map.height) return null;
			return map.tileAt(x,y);
		}
		
		public function get width():uint { return map.width; }
		public function get height():uint { return map.height; }
		
		public function setTile(x:int,y:int,tile:TileData):void {
			map.setTile(x,y,tile);
		}

	}
	
}
