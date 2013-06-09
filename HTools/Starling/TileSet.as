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
		
		public var tiles:Vector.<TileSetTileData>;
		//private var tileBMDs:Vector.<BitmapData>;
		//private var tileTexs:Vector.<Texture>;
		
		private var masterTex:Texture;
		
		private var _uploaded:Boolean;
		
		public var name:String;
		
		public function TileSet(tileWidth:int=32,tileHeight:int=32) {
			this.tileHeight=tileHeight;
			this.tileWidth=tileWidth;
			
			tiles=new Vector.<TileSetTileData>();
		}
		
		public function addTile(tile:BitmapData,atts:Object=null):TileSetTileData {
			if(_uploaded) throw new Error("Can't add to an _uploaded tileset!");
			if(tile.width!=tileWidth) throw new ArgumentError("Tiles must have the set width!");
			if(tile.height!=tileHeight) throw new ArgumentError("Tiles must have the set height!");
			
			var tileData:TileSetTileData=new TileSetTileData(tile);
			tileData.index=tiles.length;
			tileData.attributes=atts;
			
			tiles[tiles.length]=tileData;
			
			return tileData;
		}
		
		public function upload():void {
			if(_uploaded) throw new Error("can't upload a tileset twice!");
			_uploaded=true;
			
			var masterBMD:BitmapData=buildMasterBMD();
			masterTex=Texture.fromBitmapData(masterBMD);
			
			buildTileTexs();
		}
		
		private function buildMasterBMD():BitmapData {
			const len:uint=tiles.length;
			var master:BitmapData=new BitmapData(getNextPowerOfTwo(tileWidth*len),tileHeight);
			master.lock();
			
			const srcRect:Rectangle=new Rectangle(0,0,tileWidth,tileHeight);
			const dstPt:Point=new Point();
			
			for(var i:uint=0;i<len;++i) {
				var tile:TileSetTileData=tiles[i];
				var tileBMD:BitmapData=tile.bitmap;
				dstPt.x=i*tileWidth;
				master.copyPixels(tileBMD,srcRect,dstPt);
				
				tileBMD.dispose();
				tile.bitmap=null;
			}
			
			master.unlock();
			return master;
		}
		
		private function buildTileTexs():void {
			
			for(var i:uint=0;i<length;++i) {
				var tile:TileSetTileData=tiles[i];
				tile.texture=getNewTileTex(i);
			}
			
		}
		
		public function getTileTex(id:uint):Texture {
			if(!_uploaded) throw new Error("Can't get tile textures without uploading the tileset!");
			return tiles[id].texture;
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
