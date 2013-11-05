package HTools.Starling.Tilemap {
	
	/** The data for a single tile in a TileMap */
	public class TileData {
		
		/** The tile id in the tileset */
		public var tileId:uint;
		
		/** Mirror the tile x wise */
		public var flipX:Boolean;
		/** Mirror the tile y wise */
		public var flipY:Boolean;
		
		/** The associated MetaTileInstance, if any */
		public var metaInstance:MetaTileInstance;

		/** Creates a new TileId instance
		@param tileId The tile id in the tileset 
		@param flipX Mirror the tile x wise 
		@param flipY Mirror the tile y wise */
		public function TileData(tileId:uint=0,flipX:Boolean=false,flipY:Boolean=false) {
			this.tileId=tileId;
			this.flipX=flipX;
			this.flipY=flipY;
		}
		
		/** Creates a duplicate of the TileData instance
		@return The duplicate */
		public function clone():TileData {
			return new TileData(tileId,flipX,flipY);
		}

	}
	
}
