package HTools.Starling.Tilemap {
	
	/** A tile composed out of subtiles */
	public class MetaTile extends TileMap {

		/** The associated animation, if any */
		public var animation:AnimatedTile;
		
		/** Creates a new MetaTile
		@param width The width of the MetaTile, in tiles
		@param height The height of the MetaTile, in tiles
		*/
		public function MetaTile(width:uint,height:uint) {
			super(width,height);
		}
		
		public function instantiate(baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0):MetaTileInstance {
			return new MetaTileInstance(this,baseTileX,baseTileY,flipX,flipY,rotation);
		}
		
		public function fitsAt(tileMap:ITileMap,baseTileX:uint,baseTileY:uint):Boolean {
			if(width+baseTileX>tileMap.width) return false;
			if(height+baseTileY>tileMap.height) return false;
			
			return true;
		}
		
		/** Writes the MetaTile to a TileMap
		@param tileMap The TileMap to write to
		@param baseTileX The location of the left edge of the metatile in the tilemap 
		@param baseTileY The location of the top edge of the metatile in the tilemap
		@param flipX Mirror the metatile x wise
		@param flipY Mirror the metatile y wise
		*/
		public function writeToTileMap(tileMap:TileMap,baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0):void {
			instantiate(baseTileX,baseTileY,flipX,flipY,rotation).writeToTileMap(tileMap);
		}

	}
	
}
