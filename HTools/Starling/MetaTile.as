package HTools.Starling {
	
	/** A tile composed out of subtiles */
	public class MetaTile extends TileMap {

		/** The associated animation, if any */
		internal var animation:AnimatedTile;
		
		/** Creates a new MetaTile
		@param width The width of the MetaTile, in tiles
		@param height The height of the MetaTile, in tiles
		*/
		public function MetaTile(width:uint,height:uint) {
			super(width,height);
		}
		
		/** Writes the MetaTile to a TileMap
		@param tileMap The TileMap to write to
		@param baseTileX The location of the left edge of the metatile in the tilemap 
		@param baseTileY The location of the top edge of the metatile in the tilemap
		@param flipX Mirror the metatile x wise
		@param flipY Mirror the metatile y wise
		*/
		public function writeToTileMap(tileMap:TileMap,baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false):void {
			if(_width+baseTileX>=tileMap.width) throw new RangeError("Can't apply a metatile out of bounds!");
			if(_height+baseTileY>=tileMap.height) throw new RangeError("Can't apply a metatile out of bounds!");
			
			for(var myTileY:uint=0;myTileY<_height;myTileY++) {
				var outTileY:uint=baseTileY;
				if(flipY) {
					outTileY+=_height-1;
					outTileY-=myTileY;
				} else {
					outTileY+=myTileY;
				}
				for(var myTileX:uint=0;myTileX<_width;myTileX++) {
					var outTileX:uint=baseTileX;
					if(flipX) {
						outTileX+=_width-1;
						outTileX-=myTileX;
					} else {
						outTileX+=myTileX;
					}
					var i:uint=calcI(myTileX,myTileY);
					var myTileData:TileData=this.tileMap[i];
					
					if(!myTileData) continue;
					
					var theirTileData:TileData=myTileData.clone();
					theirTileData.flipX=flipX != theirTileData.flipX;
					theirTileData.flipY=flipY != theirTileData.flipY;
					
					tileMap.setTile(outTileX,outTileY,theirTileData);
				}
			}
		}

	}
	
}
