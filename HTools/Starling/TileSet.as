package HTools.Starling {
	
	import starling.textures.*;
	import starling.utils.*;
	
	import flash.display.BitmapData;
	import flash.geom.Rectangle;
	import flash.geom.Point;
	import flash.display3D.textures.Texture;
	
	public class TileSet {

		public var tileWidth:int;
		public var tileHeight:int;
		
		private var tileBMDs:Vector.<BitmapData>;
		private var tileTexs:Vector.<Texture>;
		
		private var length:uint;
		
		private var masterTex:Texture;
		
		private var _uploaded:Boolean;
		
		public function TileSet(tileWidth:int=32,tileHeight:int=32) {
			this.tileHeight=tileHeight;
			this.tileWidth=tileWidth;
			
			tileBMDs=new Vector.<BitmapData>();
		}
		
		public function addTile(tile:BitmapData):uint {
			if(_uploaded) throw new Error("Can't add to an _uploaded tileset!");
			if(tile.width!=tileWidth) throw new ArgumentError("Tiles must have the set width!");
			if(tile.height!=tileHeight) throw new ArgumentError("Tiles must have the set height!");
			tileBMDs[tileBMDs.length]=tile;
			
			return length++;
		}
		
		public function upload():void {
			if(_uploaded) throw new Error("can't upload a tileset twice!");
			_uploaded=true;
			
			var masterBMD:BitmapData=buildMasterBMD();
			masterTex=Texture.fromBitmapData(masterBMD);
			
			buildTileTexs();
		}
		
		private function buildMasterBMD():BitmapData {
			const len:uint=tileBMDs.length;
			var master:BitmapData=new BitmapData(getNextPowerOfTwo(tileWidth*len),tileHeight);
			master.lock();
			
			const srcRect:Rectangle=new Rectangle(0,0,tileWidth,tileHeight);
			const dstPt:Point=new Point();
			
			for(var i:uint=0;i<len;++i) {
				var tileBMD:BitmapData=tileBMDs[i];
				dstPt.x=i*tileWidth;
				master.copyPixels(tileBMD,srcRect,dstPt);
				
				tileBMD.dispose();
			}
			tileBMDs.length=0;
			tileBMDs=null;
			
			master.unlock();
			return master;
		}
		
		private function buildTileTexs():void {
			tileTexs=new Vector.<Texture>(length,true);
			
			for(var i:uint=0;i<length;++i) {
				tileTexs[i]=getNewTileTex(i);
			}
			
		}
		
		public function getTileTex(id:uint):Texture {
			if(!_uploaded) throw new Error("Can't get tile textures without uploading the tileset!");
			return tileTexs[id];
		}
		
		private function getNewTileTex(id:uint):Texture {
			if(!_uploaded) throw new Error("Can't get tile textures without uploading the tileset!");
			const region:Rectangle=new Rectangle(tileWidth*id,0,tileWidth,tileHeight);
			var tex:Texture=new SubTexture(masterTex,region);
			return tex;
		}
		
		public function get uploaded():Boolean { return _uploaded; }

	}
	
}
