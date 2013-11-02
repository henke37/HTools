package HTools.Starling {
	import flash.utils.ByteArray;
	
	public class MetaTileInstance {
		
		public var metaTile:MetaTile;
		
		public var baseTileX:uint;
		public var baseTileY:uint;
		
		public var flipX:Boolean;
		public var flipY:Boolean;
		
		public var animInst:AnimatedTileInstance;

		public function MetaTileInstance(metaTile:MetaTile,baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false) {
			
			this.metaTile=metaTile;
			
			this.baseTileX=baseTileX;
			this.baseTileY=baseTileY;
			
			this.flipX=flipX;
			this.flipY=flipY;
		}
		
		public function fitsOnMap(tileMap:TileMap):Boolean {
			if(metaTile.width+baseTileX>tileMap.width) return false;
			if(metaTile.height+baseTileY>tileMap.height) return false;
			
			return true;
		}
		
		/** Writes the MetaTileInstance to a TileMap
		@param tileMap The TileMap to write to
		*/
		public function writeToTileMap(tileMap:TileMap):void {
			
			//trace("Writing metatile",baseTileX,baseTileY,flipX,flipY);
			
			if(!fitsOnMap(tileMap)) throw new RangeError("Can't apply a metatile out of bounds!");
			
			for(var myTileY:uint=0;myTileY<metaTile.height;myTileY++) {
				var outTileY:uint=baseTileY;
				if(flipY) {
					outTileY+=metaTile.height-1;
					outTileY-=myTileY;
				} else {
					outTileY+=myTileY;
				}
				for(var myTileX:uint=0;myTileX<metaTile.width;myTileX++) {
					var outTileX:uint=baseTileX;
					if(flipX) {
						outTileX+=metaTile.width-1;
						outTileX-=myTileX;
					} else {
						outTileX+=myTileX;
					}
					var i:uint=metaTile.calcI(myTileX,myTileY);
					var myTileData:TileData=metaTile.tileMap[i];
					
					if(!myTileData) continue;
					
					var theirTileData:TileData=myTileData.clone();
					theirTileData.flipX=flipX != theirTileData.flipX;
					theirTileData.flipY=flipY != theirTileData.flipY;
					theirTileData.metaInstance=this;
					
					tileMap.setTile(outTileX,outTileY,theirTileData);
				}
			}
		}

	}
	
}
