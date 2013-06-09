package HTools.Starling {
	import flash.utils.ByteArray;
	
	/** A tilemap  */
	
	public class TileMap {
		
		internal var tileMap:Vector.<TileData>;
		
		internal var animations:Vector.<AnimatedTileInstance>;
		
		protected var _width:uint;
		protected var _height:uint;
		
		private static const TILE_TYPE_NORMAL:uint=1
		private static const TILE_TYPE_META:uint=2;
		private static const TILE_TYPE_ANIMATION:uint=3;
		private static const TILE_TYPE_BLANK:uint=0;

		public function TileMap(width:uint,height:uint) {
			const len:uint=width*height;
			tileMap=new Vector.<TileData>(len,true);
			_width=width;
			_height=height;
		}
		
		public function tileAt(x:uint,y:uint):TileData {
			const i:uint=calcI(x,y);
			return tileMap[i];
		}
		
		public function setTile(x:uint,y:uint,tile:TileData):void {
			const i:uint=calcI(x,y);
			tileMap[i]=tile;
		}
		
		public function get width():uint { return _width; }
		public function get height():uint { return _height; }
		
		protected function calcI(x:uint,y:uint):uint {
			if(x>=_width) throw new RangeError("x is larger than the map width!");
			if(y>=_height) throw new RangeError("y is larger than the map height!");
			
			return x+y*_width;
		}
		
		public function clear():void {
			const len:uint=_width*_height;
			for(var i:uint=0;i<len;++i) {
				tileMap[i]=null;
			}
		}
		
		public function loadTileMap(data:ByteArray,metaTileSet:MetaTileSet=null):void {
			
			for(var tileY:uint=0;tileY<_height;tileY++) {
				xLoop: for(var tileX:uint=0;tileX<_width;tileX++) {
					var i:uint=calcI(tileX,tileY);
					//check for already set tile, to allow for metatile compression
					var tileData:TileData=tileMap[i];
					if(tileData) continue;
					
					var b:uint=data.readByte();
					
					var flipX:Boolean=Boolean(b& 1<<7);
					var flipY:Boolean=Boolean(b& 1<<6);
					var type:uint=b & 3;
					
					if(type==TILE_TYPE_BLANK) {
						continue;
					}
					
					var tileIndex:uint=data.readByte();
					
					switch(type) {
						case TILE_TYPE_ANIMATION:
							var animInst:AnimatedTileInstance=metaTileSet.animations[tileIndex].instantiate(this,tileX,tileY,flipX,flipY);
							//TODO: figure out what to do with the instance
						break;
						
						case TILE_TYPE_META:
							var metaTile:MetaTile=metaTileSet.metaTiles[tileIndex];
							metaTile.writeToTileMap(this,tileX,tileY,flipX,flipY);
						break;
					
						case TILE_TYPE_NORMAL:
							tileMap[i]=new TileData(tileIndex,flipX,flipY);
						break;
					}
				}
			}
		}
		
		public function resize(newWidth:uint,newHeight:uint):void {
			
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
		}
		
		public function clone():TileMap {
			var copy:TileMap=new TileMap(_width,_height);
			
			const maxI:uint=_width*_height;
			
			for (var i:uint=0;i<maxI;++i) {
				copy.tileMap[i]=tileMap[i].clone();
			}
				
			return copy;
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

	}
	
}
