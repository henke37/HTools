package HTools.Starling {
	import flash.display.*;
	import flash.geom.*;
	
	public class MetaTileSet extends TileSet {
		
		public var metaTiles:Vector.<MetaTile>;
		public var animations:Vector.<AnimatedTile>;

		public function MetaTileSet() {
			metaTiles=new Vector.<MetaTile>();
			animations=new Vector.<AnimatedTile>();
		}
		
		public function addDrawing(drawing:DisplayObject,atts:Object=null):Object {
			if(drawing is MovieClip) {
				return drawMC(MovieClip(drawing),atts);
			} else {
				return buildAndAddMetaTileFromDisplayObject(drawing,atts);
			}
		}
		
		public function drawMC(drawing:MovieClip,atts:Object=null):AnimatedTile {
			var anim:AnimatedTile=new AnimatedTile();
			const frameC:uint=drawing.totalFrames-1;
			anim.frames.length=frameC;
			
			for(var frameNr:uint=0;frameNr<frameC;++frameNr) {
				var bmd:BitmapData=new BitmapData(drawing.width,drawing.height);
				bmd.draw(drawing);
				
				drawing.nextFrame();
				
				var metaTile:MetaTile=buildAndAddMetaTileFromBitmapData(bmd,atts);
				metaTile.animation=anim;
				
				var frame:AnimatedTileFrame=new AnimatedTileFrame(metaTile);
				anim.frames[frameNr]=frame;
			}
			
			animations.push(anim);
			
			return anim;
		}
		
		public function buildAndAddMetaTileFromDisplayObject(drawing:DisplayObject,atts=null):MetaTile {
			var bmd:BitmapData=new BitmapData(drawing.width,drawing.height);
			bmd.draw(drawing);
			return buildAndAddMetaTileFromBitmapData(bmd,atts);
		}

		/**
		@return The created MetaTile*/
		public function buildAndAddMetaTileFromBitmapData(baseBMD:BitmapData,atts:Object=null):MetaTile {
			var tilesX:uint=Math.ceil(baseBMD.width/tileWidth);
			var tilesY:uint=Math.ceil(baseBMD.height/tileHeight);
			
			var metaTile:MetaTile=new MetaTile(tilesX,tilesY);
			
			var src:Rectangle=new Rectangle(0,0,tileWidth,tileHeight);
			const dst:Point=new Point();
			
			for(var tileY:uint=0;tileY<tilesY;++tileY) {
				src.y=tileY*tileHeight;
				for(var tileX:uint=0;tileX<tilesX;++tileX) {
					src.x=tileX*tileWidth;
					
					var tileBMD:BitmapData=new BitmapData(tileWidth,tileHeight);
					tileBMD.copyPixels(baseBMD,src,dst);
					
					var tile:TileSetTileData=addTile(tileBMD,atts);
					
					metaTile.setTile(tileX,tileY,new TileData(tile.index));
				}
			}
			
			metaTiles[metaTiles.length]=metaTile;
			
			return metaTile;
		}
		
		public function addTileByAttributes(attributes:Object):void {
			var metaTileClass:Class=attributes.cl;
			var drawing:DisplayObject=new metaTileClass();
			
			addDrawing(drawing,attributes);
		}
		
		protected function markMetaSubtiles(metaTile:MetaTile,attributes:Object):void {
			for(var tileY:uint=0;tileY<metaTile.height;++tileY) {
				for(var tileX:uint=0;tileX<metaTile.width;++tileX) {
					var tileData:TileData=metaTile.tileAt(tileX,tileY);
					
					var tile:TileSetTileData=tiles[tileData.tileId];
					tile.attributes=attributes
				}
			}
		}

	}
	
}
