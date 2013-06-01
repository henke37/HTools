package HTools.Starling {
	import flash.display.BitmapData;
	import starling.textures.Texture;
	
	public class TileSetTileData {
		
		public var bitmap:BitmapData;
		public var texture:Texture;
		
		public var attributes:Object;
		
		public var index:uint;

		public function TileSetTileData(bitmap:BitmapData) {
			this.bitmap=bitmap;
		}

	}
	
}
