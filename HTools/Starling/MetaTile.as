package HTools.Starling {
	
	public class MetaTile extends TileMap {

		internal var animation:AnimatedTile;
		
		public function MetaTile(width:uint,height:uint) {
			super(width,height);
		}
		
		public function writeToTileMap(tileMap:TileMap,baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false):void {
			if(_width+baseTileX>=tileMap.width) throw new RangeError("Can't apply a metatile out of bounds!");
			if(_height+baseTileY>=tileMap.height) throw new RangeError("Can't apply a metatile out of bounds!");
			
			for(var myTileY:uint=0;myTileY<_height;myTileY++) {
				var outTileY:uint=baseTileY;
				if(flipY) {
					outTileY+=_height;
					outTileY-=myTileY;
				} else {
					outTileY+=myTileY;
				}
				for(var myTileX:uint=0;myTileX<_width;myTileX++) {
					var outTileX:uint=baseTileX;
					if(flipX) {
						outTileX+=_width;
						outTileX-=myTileX;
					} else {
						outTileX+=myTileX;
					}
					var i:uint=calcI(myTileX,myTileY);
					var myTileData:TileData=tileMap[i];
					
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
