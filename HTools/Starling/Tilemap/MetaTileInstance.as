package HTools.Starling.Tilemap {
	import flash.utils.ByteArray;
	
	public class MetaTileInstance {
		
		public var metaTile:MetaTile;
		
		public var baseTileX:uint;
		public var baseTileY:uint;
		
		public var flipX:Boolean;
		public var flipY:Boolean;
		
		/** Rotate the meta tile
		<p><strong>This must be an enum, not a normal angle unit!</strong></p>
		**/
		public var rotation:uint;
		
		public var animInst:AnimatedTileInstance;

		public function MetaTileInstance(metaTile:MetaTile,baseTileX:uint,baseTileY:uint,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0) {
			
			this.metaTile=metaTile;
			
			this.baseTileX=baseTileX;
			this.baseTileY=baseTileY;
			
			this.flipX=flipX;
			this.flipY=flipY;
			
			this.rotation=rotation;
		}
		
		public function clone():MetaTileInstance {
			return new MetaTileInstance(metaTile,baseTileX,baseTileY,flipX,flipY,rotation);
		}
		
		public function get tilesX():uint {
			if(rotation== TileData.ROTATE_90 ||rotation==TileData.ROTATE_270) {
				return metaTile.height;
			} else {
				return metaTile.width;
			}
		}
		
		public function get tilesY():uint {
			if(rotation== TileData.ROTATE_90 ||rotation==TileData.ROTATE_270) {
				return metaTile.width;
			} else {
				return metaTile.height;
			}
		}
		
		public function fitsOnMap(tileMap:TileMap):Boolean {
			if(tilesX+baseTileX>tileMap.width) return false;
			if(tilesY+baseTileY>tileMap.height) return false;
			
			return true;
		}
		
		public function breakUp(tileMap:TileMap):void {
			
			for(var myTileY:uint=0;myTileY<tilesY;myTileY++) {
				var outTileY:uint=baseTileY+myTileY;
				
				for(var myTileX:uint=0;myTileX<tilesX;myTileX++) {
					var outTileX:uint=baseTileX+myTileX;
					
					var i:uint=tileMap.calcI(outTileX,outTileY);
					
					var tileData:TileData=tileMap.tileMap[i];
					
					if(!tileData) return;
					
					tileData.metaInstance=null;
				}
			}
		}
		
		/** Writes the MetaTileInstance to a TileMap
		@param tileMap The TileMap to write to
		*/
		public function writeToTileMap(tileMap:TileMap):void {
			
			//trace("Writing metatile",baseTileX,baseTileY,flipX,flipY);
			
			if(!fitsOnMap(tileMap)) throw new RangeError("Can't apply a metatile out of bounds!");
			
			var adjustedRotation:uint;			
			if(rotation== TileData.ROTATE_90 ||rotation==TileData.ROTATE_270) {
				adjustedRotation=(rotation+uint(flipX)*2+uint(flipY)*2)%4;
			} else {
				adjustedRotation=rotation;
			}
			
			
			for(var myTileY:uint=0;myTileY<tilesY;myTileY++) {
				var outTileY:uint=baseTileY;
				if(flipY) {
					outTileY+=metaTile.height-1;
					outTileY-=myTileY;
				} else {
					outTileY+=myTileY;
				}
				for(var myTileX:uint=0;myTileX<tilesX;myTileX++) {
					var outTileX:uint=baseTileX;
					if(flipX) {
						outTileX+=metaTile.width-1;
						outTileX-=myTileX;
					} else {
						outTileX+=myTileX;
					}
					
					var readX:uint,readY:uint;
					
					switch(adjustedRotation) {
						case TileData.ROTATE_NONE:
							readX=myTileX;
							readY=myTileY;
						break;
						
						case TileData.ROTATE_90:
							readY=metaTile.height-1-myTileX;
							readX=myTileY;
							
						break;
						
						case TileData.ROTATE_180:
							readX=metaTile.width-1-myTileX;
							readY=metaTile.height-1-myTileY;
						break;
						
						case TileData.ROTATE_270:
							readY=myTileX;
							readX=metaTile.width-1-myTileY;
						break;
					}
					
					var i:uint=metaTile.calcI(readX,readY);
					var myTileData:TileData=metaTile.tileMap[i];
					
					if(!myTileData) continue;
					
					//ensure that any covered metatiles are correctly broken up so that
					//any partial overlaps wont cause trouble for serialization
					var theirOldTileData:TileData=tileMap.tileAt(outTileX,outTileY);
					if(theirOldTileData && theirOldTileData.metaInstance) {
						theirOldTileData.metaInstance.breakUp(tileMap);
					}
					
					var theirTileData:TileData=myTileData.clone();
					theirTileData.flipX=flipX != theirTileData.flipX;
					theirTileData.flipY=flipY != theirTileData.flipY;
					theirTileData.rotation = (this.rotation+theirTileData.rotation) % 4;
					theirTileData.metaInstance=this;
					
					tileMap.setTile(outTileX,outTileY,theirTileData);
				}
			}
		}

	}
	
}
