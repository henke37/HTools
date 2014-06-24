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
		
		/** Creates a shallow duplicate of the MetaTileInstance. The referenced MetaTile itself is not cloned. */
		public function clone():MetaTileInstance {
			return new MetaTileInstance(metaTile,baseTileX,baseTileY,flipX,flipY,rotation);
		}
		
		/** The width of the metatile instance, after any rotation. */
		public function get tilesX():uint {
			if(rotation== TileData.ROTATE_90 ||rotation==TileData.ROTATE_270) {
				return metaTile.height;
			} else {
				return metaTile.width;
			}
		}
		
		/** The height of the metatile instance, after any rotation. */
		public function get tilesY():uint {
			if(rotation== TileData.ROTATE_90 ||rotation==TileData.ROTATE_270) {
				return metaTile.width;
			} else {
				return metaTile.height;
			}
		}
		
		/** Checks if the metatile instance would fit on an ITileMap.
		@param tileMap The ITileMap to check against
		@return If the instance fits */
		public function fitsOnMap(tileMap:ITileMap):Boolean {
			if(tilesX+baseTileX>tileMap.width) return false;
			if(tilesY+baseTileY>tileMap.height) return false;
			
			return true;
		}
		
		/** Decomposes a metatile instance so that all tiles that it is composed of no longer refer to it.
		@param timeMap The ITileMap to work on. */
		public function breakUp(tileMap:ITileMap):void {
			
			for(var myTileY:uint=0;myTileY<tilesY;myTileY++) {
				var outTileY:uint=baseTileY+myTileY;
				
				for(var myTileX:uint=0;myTileX<tilesX;myTileX++) {
					var outTileX:uint=baseTileX+myTileX;
					
					var tileData:TileData=tileMap.tileAt(outTileX,outTileY);
					
					if(!tileData) return;
					
					tileData.metaInstance=null;
					
					tileMap.setTile(outTileX,outTileY,tileData);
				}
			}
		}
		
		/** Writes the MetaTileInstance to an ITileMap
		@param tileMap The TileMap to write to
		*/
		public function writeToTileMap(tileMap:ITileMap):void {
			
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
