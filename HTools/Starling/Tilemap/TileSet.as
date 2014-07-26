package HTools.Starling.Tilemap {
	
	import starling.textures.*;
	import starling.utils.*;
	
	import flash.display.BitmapData;
	import flash.geom.Rectangle;
	import flash.geom.Point;
	
	use namespace tilemapInternal;
	
	/** A set of tiles */
	public class TileSet {

		/** The width of a tile in the tileset */
		public var tileWidth:int;
		/** The hegiht of a tile in the tileset */
		public var tileHeight:int;
		
		/** If the tiles in the tileset are transparent or not. */
		public var transparent:Boolean;
		
		public var tiles:Vector.<TileSetTileData>;
		
		tilemapInternal var masterTex:Texture;
		tilemapInternal var masterBMD:BitmapData;
		
		private var _uploaded:Boolean;
		
		protected static const bmdFillColor:uint=0x00FF00FF;
		
		/** The name of the tileset */
		public var name:String;
		
		public function TileSet(tileWidth:int=32,tileHeight:int=32) {
			this.tileHeight=tileHeight;
			this.tileWidth=tileWidth;
			
			tiles=new Vector.<TileSetTileData>();
		}
		
		/** Adds a tile to the tileset 
		@param tile The BitmapData for the tile
		@param atts The attributes object for the tile, if any 
		@return The TileSetTileData for the tile
		@throws Error Can't add to an uploaded tileset!*/
		public function addTile(tile:BitmapData,atts:Object=null):TileSetTileData {
			if(_uploaded) throw new Error("Can't add to an uploaded tileset!");
			if(tile.width!=tileWidth) throw new ArgumentError("Tiles must have the set width!");
			if(tile.height!=tileHeight) throw new ArgumentError("Tiles must have the set height!");
			
			var tileData:TileSetTileData=new TileSetTileData(tile);
			tileData.index=tiles.length;
			tileData.attributes=atts;
			
			tiles[tiles.length]=tileData;
			
			return tileData;
		}
		
		/** Uploads the tiles to the GPU, making them ready for display in starling
		@throws Error Can't upload a tileset twice! */
		public function upload():void {
			const maxTextureWidth:Number=2048;
			const tilesPerRow:uint=Math.floor(maxTextureWidth/tileWidth);
			
			if(_uploaded) throw new Error("can't upload a tileset twice!");
			_uploaded=true;
			
			if(!masterBMD) {
				buildMasterBMD(tilesPerRow);
			}
			masterTex=Texture.fromBitmapData(masterBMD);
			
			buildTileTexs(tilesPerRow);
		}
		
		public function unloadAll():void {
			unloadTexture();
			masterBMD.dispose();
			masterBMD=null;
			tiles.length=0;
			tiles=null;
		}
		
		public function unloadTexture():void {
			_uploaded=false;
			masterTex.dispose();
			killSubTextures();
		}
		
		private function killSubTextures():void {
			const len:uint=tiles.length;
			for(var i:uint=0;i<len;++i) {
				var tile:TileSetTileData=tiles[i];
				tile.texture.dispose();
				tile.texture=null;
			}
		}
		
		private function buildMasterBMD(tilesPerRow:uint):BitmapData {
			const len:uint=tiles.length;
			const rows:uint=Math.ceil(tiles.length/tilesPerRow);
			
			const masterWidth:Number=getNextPowerOfTwo(tileWidth*tilesPerRow);
			const masterHeight:Number=getNextPowerOfTwo(tileHeight*rows);
			masterBMD=new BitmapData(masterWidth,masterHeight,transparent,bmdFillColor);
			masterBMD.lock();
			
			const srcRect:Rectangle=new Rectangle(0,0,tileWidth,tileHeight);
			const dstPt:Point=new Point();
			
			for(var i:uint=0;i<len;++i) {
				var tile:TileSetTileData=tiles[i];
				var tileBMD:BitmapData=tile.bitmap;
				dstPt.x=(i%tilesPerRow)*tileWidth;
				dstPt.y=uint(i/tilesPerRow)*tileHeight;
				masterBMD.copyPixels(tileBMD,srcRect,dstPt);
				
				tileBMD.dispose();
				tile.bitmap=null;
			}
			
			masterBMD.unlock();
			return masterBMD;
		}
		
		private function buildTileTexs(tilesPerRow:uint):void {
			
			for(var i:uint=0;i<tiles.length;++i) {
				var tile:TileSetTileData=tiles[i];
				var region:Rectangle=new Rectangle(
					(i%tilesPerRow)*tileWidth,
					uint(i/tilesPerRow)*tileHeight,
					tileWidth,
					tileHeight
				);
				tile.texture=new SubTexture(masterTex,region,false);
			}
			
		}
		
		/** Gets the Texture for a tile
		@param id The id of the tile
		@return The Texture for the tile
		@throws Error Can't get tile textures without uploading the tileset!
		*/
		public function getTileTex(id:uint):Texture {
			if(!_uploaded) throw new Error("Can't get tile textures without uploading the tileset!");
			return tiles[id].texture;
		}
		
		/** True if the tileset has been uploaded to the GPU */
		public function get uploaded():Boolean { return _uploaded; }
		
		/** The ammount of tiles in the tileset*/
		public function get length():uint { return tiles.length; }

	}
	
}
