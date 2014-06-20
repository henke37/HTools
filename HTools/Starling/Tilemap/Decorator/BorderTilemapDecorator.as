package HTools.Starling.Tilemap.Decorator {
	
	import HTools.Starling.Tilemap.*;
	
	public class BorderTilemapDecorator implements ITileMap {
		
		public var map:ITileMap;
		
		public var leftBorder:TileData;
		public var topBorder:TileData;
		public var rightBorder:TileData;
		public var bottomBorder:TileData;

		public function BorderTilemapDecorator(map:ITileMap=null) {
			this.map=map;
		}
		
		public function tileAt(x:int,y:int):TileData {
			if(!map) return null;
			if(x<0) return leftBorder;
			if(y<0) return topBorder;
			if(x>=map.width) return rightBorder;
			if(y>=map.height) return bottomBorder;
			return map.tileAt(x,y);
		}
		
		public function get width():uint { return map.width; }
		public function get height():uint { return map.height; }
		
		public function setTile(x:int,y:int,tile:TileData):void {
			map.setTile(x,y,tile);
		}

	}
	
}
