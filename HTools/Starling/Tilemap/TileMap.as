package HTools.Starling.Tilemap {
	import flash.utils.*;
	
	import HTools.readVarLen;
	import HTools.writeVarLen;
	
	/** A tilemap  */
	
	public class TileMap implements ITileMap {
		
		internal var tileMap:Vector.<TileData>;
		
		public var animations:Vector.<AnimatedTileInstance>;
		
		protected var _width:uint;
		protected var _height:uint;
		
		private static const TILE_TYPE_NORMAL:uint=1
		private static const TILE_TYPE_META:uint=2;
		private static const TILE_TYPE_ANIMATION:uint=3;
		private static const TILE_TYPE_BLANK:uint=0;

		/** initializes an empty tilemap
		@param width The number of tiles on the x axis
		@param height The number of tiles on the y axis
		*/
		public function TileMap(width:uint,height:uint) {
			const len:uint=width*height;
			if(len==0) throw new RangeError("Width and height can't be zero!");
			tileMap=new Vector.<TileData>(len,true);
			animations=new Vector.<AnimatedTileInstance>();
			_width=width;
			_height=height;
		}
		
		/**
		@param x The tile position (in tiles) from the left edge of the tilemap
		@param y The tile position (in tiles) from the top edge of the tilemap
		@throws RangeError The coordinate is out of bounds
		*/
		public function tileAt(x:int,y:int):TileData {
			const i:uint=calcI(x,y);
			return tileMap[i];
		}
		
		public function setTile(x:int,y:int,tile:TileData):void {
			const i:uint=calcI(x,y);
			tileMap[i]=tile;
		}
		
		/** The width of the tilemap, in tiles */
		public function get width():uint { return _width; }
		/** The height of the tilemap, in tiles */
		public function get height():uint { return _height; }
		
		public function calcI(x:int,y:int):uint {
			if(x<0) throw new RangeError("x is smaller than 0!");
			if(y<0) throw new RangeError("y is smaller than 0!");
			if(x>=_width) throw new RangeError("x is larger than the map width!");
			if(y>=_height) throw new RangeError("y is larger than the map height!");
			
			return x+y*_width;
		}
		
		/** Clears the tilemap */
		public function clear():void {
			fill(null);
		}
		
		/** Sets all tiles to a specific TileData.
		@param tile The TileData to assign to all tiles. It will <strong>not</strong> be cloned.
		*/
		public function fill(tile:TileData):void {
			const len:uint=_width*_height;
			for(var i:uint=0;i<len;++i) {
				tileMap[i]=tile;
			}
		}
		
		/** Loads a tilemap from a ByteArray
		@param data The ByteArray to load from
		@param metaTileSet The MetaTileSet to use, if using metatiles
		@return The loaded tilemap
		*/
		public static function loadTileMap(data:ByteArray,metaTileSet:MetaTileSet=null):TileMap {
			var tilesX:uint=data.readInt();
			var tilesY:uint=data.readInt();
			
			var map:TileMap=new TileMap(tilesX,tilesY);
			map.internalLoadTileMap(data,metaTileSet);
			
			return map;
		}
		
		private function internalLoadTileMap(data:ByteArray,metaTileSet:MetaTileSet=null):void {
			
			for(var tileY:uint=0;tileY<_height;tileY++) {
				xLoop: for(var tileX:uint=0;tileX<_width;tileX++) {
					var i:uint=calcI(tileX,tileY);
					//check for already set tile, to allow for metatile compression
					var tileData:TileData=tileMap[i];
					if(tileData) continue;
					
					var b:uint=data.readUnsignedByte();
					
					//trace(flagsToString(b),tileX,tileY);
					
					var flipX:Boolean=Boolean(b& 1<<7);
					var flipY:Boolean=Boolean(b& 1<<6);
					var rotation:uint=(b >>> 4) & 3;
					var hasTint:Boolean=Boolean(b& 1<<2);
					var type:uint=b & 3;
					
					if(type==TILE_TYPE_BLANK) {
						continue;
					}
					
					var tileIndex:uint=readVarLen(data);
					
					switch(type) {
						case TILE_TYPE_ANIMATION:
							var animInst:AnimatedTileInstance=metaTileSet.animations[tileIndex].instantiate(this,tileX,tileY,flipX,flipY,rotation);
							animations[animations.length]=animInst;
							animInst.tick();
						break;
						
						case TILE_TYPE_META:
							var metaTile:MetaTile=metaTileSet.metaTiles[tileIndex];
							var metaInst:MetaTileInstance=metaTile.instantiate(tileX,tileY,flipX,flipY,rotation);
							metaInst.writeToTileMap(this);
						break;
					
						case TILE_TYPE_NORMAL:
							if(hasTint) {
								var tintedTileData:TintedTileData=new TintedTileData(tileIndex,flipX,flipY,rotation);
								
								tintedTileData.tint0=data.readUnsignedInt();
								tintedTileData.tint1=data.readUnsignedInt();
								tintedTileData.tint2=data.readUnsignedInt();
								tintedTileData.tint3=data.readUnsignedInt();
								
								tintedTileData.alpha0=data.readFloat();
								tintedTileData.alpha1=data.readFloat();
								tintedTileData.alpha2=data.readFloat();
								tintedTileData.alpha3=data.readFloat();
								
								tileMap[i]=tintedTileData;
								
							} else {
								tileMap[i]=new TileData(tileIndex,flipX,flipY,rotation);
							}
						break;
						
						default:
							throw new ArgumentError("Unknown tile type!");
						break;
					}
				}
			}
		}
		
		public function saveTileMap(metaTileSet:MetaTileSet=null,out:ByteArray=null):ByteArray {

			out||=new ByteArray();
			
			out.writeUnsignedInt(_width);
			out.writeUnsignedInt(_height);			
			
			var writtenMetas:Dictionary=new Dictionary();
			
			for(var tileY:uint=0;tileY<_height;tileY++) {
				xLoop: for(var tileX:uint=0;tileX<_width;tileX++) {
					var i:uint=calcI(tileX,tileY);
					var tileData:TileData=tileMap[i];
					
					//check for blanks
					if(!tileData) {
						//trace(flagsToString(TILE_TYPE_BLANK),tileX,tileY);
						out.writeByte(TILE_TYPE_BLANK);
						continue;
					}
					
					var flags:uint;
					var tileIndex:uint;
					
					var tintedTileData:TintedTileData=tileData as TintedTileData;
					
					var metaData:MetaTileInstance=tileData.metaInstance;
					
					if(metaData) {
						if(metaData in writtenMetas) {
							continue;
						}
						writtenMetas[metaData]=true;
						
						var animData:AnimatedTileInstance=metaData.animInst;
						
						if(animData) {
							flags=TILE_TYPE_ANIMATION;
							flags|=animData.flipX?(1<<7):0;
							flags|=animData.flipY?(1<<6):0;
							flags|=animData.rotation<<4;
							tileIndex=metaTileSet.animations.indexOf(animData.animation);
						} else {						
							flags=TILE_TYPE_META;
							flags|=metaData.flipX?(1<<7):0;
							flags|=metaData.flipY?(1<<6):0;
							flags|=metaData.rotation<<4;
							tileIndex=metaTileSet.metaTiles.indexOf(metaData.metaTile);
						}
					} else {
						flags=TILE_TYPE_NORMAL;
						flags|=tileData.flipX?(1<<7):0;
						flags|=tileData.flipY?(1<<6):0;
						flags|=tileData.rotation<<4;
						flags|=tintedTileData?(1<<2):0;
						tileIndex=tileData.tileId;
					}
					
					//trace(flagsToString(flags),tileX,tileY);
					
					out.writeByte(flags);
					writeVarLen(out,tileIndex);
					
					if(tintedTileData) {
						out.writeUnsignedInt(tintedTileData.tint0);
						out.writeUnsignedInt(tintedTileData.tint1);
						out.writeUnsignedInt(tintedTileData.tint2);
						out.writeUnsignedInt(tintedTileData.tint3);
						
						out.writeFloat(tintedTileData.alpha0);
						out.writeFloat(tintedTileData.alpha1);
						out.writeFloat(tintedTileData.alpha2);
						out.writeFloat(tintedTileData.alpha3);
					}
				}
			}
			
			return out;
		}
		
		public function runAnimations():void {
			for each(var anim:AnimatedTileInstance in animations) {
				anim.tick();
			}
		}
		
		/** Resizes the tilemap, keeping the old content where possible. New areas are empty.
		@param newWidth The new width of the tilemap, in tiles
		@param newHeight The new height of the tilemap, in tiles
		*/
		public function resize(newWidth:uint,newHeight:uint):void {
			
			if(newWidth==_width && newHeight==_height) return;
			
			const tilesX:uint=(_width>newWidth?newWidth:_width);
			const tilesY:uint=(_height>newHeight?newHeight:_height);
			
			var newTileMap:Vector.<TileData>=new Vector.<TileData>(newWidth*newHeight,true);
			
			for(var tileY:uint=0;tileY<tilesY;tileY++) {
				for(var tileX:uint=0;tileX<tilesX;tileX++) {

					var newI:uint=tileX+tileY*newWidth;
					var oldI:uint=calcI(tileX,tileY);
					
					newTileMap[newI]=tileMap[oldI];
				}
			}
			
			tileMap=newTileMap;
			
			_width=newWidth;
			_height=newHeight;
		}
		
		/** Duplicates the tilemap, creating a deep copy that can be edited independently. */
		public function clone():TileMap {
			var copy:TileMap=new TileMap(_width,_height);
			
			const metas:Vector.<MetaTileInstance>=new Vector.<MetaTileInstance>();
			
			const maxI:uint=_width*_height;
			
			for (var i:uint=0;i<maxI;++i) {
				var baseTile:TileData=tileMap[i];
				if(!baseTile) continue;
				if(baseTile.metaInstance) {
					metas.push(baseTile.metaInstance.clone());
				}
				copy.tileMap[i]=baseTile.clone();
			}
			
			for each(var meta:MetaTileInstance in metas) {
				meta.writeToTileMap(copy);
			}
			
			var newAnimations:Vector.<AnimatedTileInstance>=new Vector.<AnimatedTileInstance>(animations.length);
			for(i=0;i<animations.length;++i) {
				newAnimations[i]=animations[i].clone(copy);
			}
			copy.animations=newAnimations;
				
			return copy;
		}
		
		/** Duplicate a subrect of the tilemap
		Warning: MetaTile unsafe!
		@param left The x position of the left side of the subrect
		@param top The y position of the top side of the subrect
		@param width The width of the subrect
		@param height The height of the subrect
		@return A new TileMap containing the subrect
		*/
		public function duplicateSubRect(left:uint,top:uint,newWidth:uint,newHeight:uint):TileMap {
			if(left+newWidth>_width+1) throw new RangeError("Subrect too wide!");
			if(top+newHeight>_height+1) throw new RangeError("Subrect too high!");
			
			var copy:TileMap=new TileMap(newWidth,newHeight);
			
			for(var subYPos:uint=0;subYPos<newHeight;++subYPos) {
				var mainYPos:uint=subYPos+top;
				for(var subXPos:uint=0;subXPos<newWidth;++subXPos) {
					var mainXPos:uint=subXPos+left;
					
					var mainI:uint=calcI(mainXPos,mainYPos);
					var subI:uint=copy.calcI(subXPos,subYPos);
					copy.tileMap[subI]=tileMap[mainI];
				}
			}
			return copy;
		}
		
		/** Copies tiles from another tilemap.
		Warning: MetaTile unsafe!
		@param left The x position of the left side of the tilemap to write
		@param top The y position of the top side of the tilemap to write
		@param source The tilemap to write
		*/
		public function copyFromTileMap(left:uint,top:uint,stamp:ITileMap):void {
			if(left+stamp.width>_width+1) throw new RangeError("Stamp doesn't fit x wise!");
			if(top+stamp.height>_height+1) throw new RangeError("Stamp doesn't fit y wise!");
			for(var subYPos:uint=0;subYPos<stamp.height;++subYPos) {
				var mainYPos:uint=subYPos+top;
				for(var subXPos:uint=0;subXPos<stamp.width;++subXPos) {
					var mainXPos:uint=subXPos+left;
					var tile:TileData=stamp.tileAt(subXPos,subYPos);
					
					var mainI:uint=calcI(mainXPos,mainYPos);
					tileMap[mainI]=tile;
				}
			}
		}
		
		/** Finds all the MetaTileInstances in a given area.
		MetaTileInstaces are not listed more than once.
		
		@param left The x position of the left side of the area
		@param top The y position of the top side of the are
		@param width The width of the are
		@param height The height of the are
		@param out The Dictionary to store the MetaTileInstance references in. It will not be emptied beforehand.
		@return A Dictionary holding the MetaTileInstances in the given area.
		*/
		public function metaTileInstancesInArea(left:uint,top:uint,areaWidth:uint,areaHeight:uint,out:Dictionary=null):Dictionary {
			out||=new Dictionary();
			for(var subYPos:uint=0;subYPos<areaHeight;++subYPos) {
				var mainYPos:uint=subYPos+top;
				for(var subXPos:uint=0;subXPos<areaWidth;++subXPos) {
					var mainXPos:uint=subXPos+left;
					
					var tile:TileData=tileAt(mainXPos,mainYPos);
					if(!tile) continue;
					if(tile.metaInstance) {
						out[tile.metaInstance]=tile.metaInstance;
					}
				}
			}
			return out;
		}
		
		public function toString():String {
			var o:String="";
			for(var yPos:uint=0;yPos<_height;++yPos) {
				for(var xPos:uint=0;xPos<_width;++xPos) {
					o+=String(tileAt(xPos,yPos));
				}
				o+="\n";
			}
			return o;
		}
		
		private function flagsToString(flags:uint):String {
			var tileType:uint=flags &3;
			const tileTypes:Object={0: "B", 1: "N", 2: "M", 3: "A" }
			var tileTypeName:String=tileTypes [tileType];
			
			var flipX:Boolean=Boolean(flags& 1<<7);
			var flipY:Boolean=Boolean(flags& 1<<6);
			
			return tileTypeName+(flipX?"T":"F")+(flipY?"T":"F");
		}

	}
	
}
