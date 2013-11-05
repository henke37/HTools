package HTools.Starling.Tilemap.Decorator {
	
	public class WraparoundTilemapDecorator implements ITileMap {
		
		private var real:ITileMap;

		public function WraparoundTilemapDecorator(real:ITileMap) {
			if(!real) throw new ArgumentError("Tilemap must not be null!");
			this.real=real;
		}
		
		public function get width():uint { return real.width; }
		public function get height():uint { return real.height; }
		
		public function tileAt(x:int,y:int):TileData {
			x%=real.width;
			if(x<0) x+=real.width;
			y%=real.height;
			if(y<0) y+=real.height;
			
			return real.tileAt(x,y);			
		}
		
		public function setTile(x:int,y:int,tile:TileData):void {
			x%=real.width;
			if(x<0) x+=real.width;
			y%=real.height;
			if(y<0) y+=real.height;
			
			return real.setTile(x,y);			
		}

	}
	
}
