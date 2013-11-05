package HTools.Starling.Tilemap {
	import flash.display.BitmapData;
	import starling.textures.Texture;
	
	/** The data about a tile in a TileSet */
	public class TileSetTileData {
		
		/** The bitmap for the tile */
		public var bitmap:BitmapData;
		/** The texture for the tile */
		public var texture:Texture;
		
		/** The attributes object for the tile */
		public var attributes:Object;
		
		/** The tile index */
		public var index:uint;

		/** Creates a new TileSetTileData instance
		@param bitmap The bitmap for the tile
		*/
		public function TileSetTileData(bitmap:BitmapData) {
			this.bitmap=bitmap;
		}

	}
	
}
