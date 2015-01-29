package HTools.Starling.Tilemap {
	
	/** The data for a single tile in a TileMap */
	public class TileData {
		
		/** The tile id in the tileset */
		public var tileId:uint;
		
		/** Mirror the tile x wise */
		public var flipX:Boolean;
		/** Mirror the tile y wise */
		public var flipY:Boolean;
		
		/** Rotate the tile
		<p><strong>This must be an enum, not a normal angle unit!</strong></p>
		**/
		public var rotation:uint;
		
		public static const ROTATE_NONE:uint=0;
		public static const ROTATE_90:uint=1;
		public static const ROTATE_180:uint=2;
		public static const ROTATE_270:uint=3;
		public static const ROTATE_WARP:uint=4;
		
		/** The associated MetaTileInstance, if any */
		public var metaInstance:MetaTileInstance;

		/** Creates a new TileId instance
		@param tileId The tile id in the tileset 
		@param flipX Mirror the tile x wise 
		@param flipY Mirror the tile y wise */
		public function TileData(tileId:uint=0,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0) {
			this.tileId=tileId;
			this.flipX=flipX;
			this.flipY=flipY;
			this.rotation=rotation;
		}
		
		/** Creates a duplicate of the TileData instance
		@return The duplicate */
		public function clone():TileData {
			return new TileData(tileId,flipX,flipY,rotation);
		}
		
		public function asTinted():TintedTileData {
			return new TintedTileData(tileId,flipX,flipY,rotation);
		}

	}
	
}
