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
		
		public function addDrawing(drawing:DisplayObject):void {
			if(drawing is MovieClip) {
				drawMC(MovieClip(drawing));
			} else {
				var bmd:BitmapData=new BitmapData(drawing.width,drawing.height);
				bmd.draw(drawing);
				buildAndAddMetaTile(bmd);
			}
		}
		
		private function drawMC(drawing:MovieClip):AnimatedTile {
			var anim:AnimatedTile=new AnimatedTile();
			const frameC:uint=drawing.totalFrames-1;
			anim.frames.length=frameC;
			
			for(var frameNr:uint=0;frameNr<frameC;++frameNr) {
				var bmd:BitmapData=new BitmapData(drawing.width,drawing.height);
				bmd.draw(drawing);
				
				drawing.nextFrame();
				
				var metaTile:MetaTile=buildAndAddMetaTile(bmd);
				metaTile.animation=anim;
				
				var frame:AnimatedTileFrame=new AnimatedTileFrame(metaTile);
				anim.frames[frameNr]=frame;
			}
			
			animations.push(anim);
			
			return anim;
		}

		/**
		@return The created MetaTile*/
		public function buildAndAddMetaTile(baseBMD:BitmapData):MetaTile {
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
					
					var tileIndex:uint=addTile(tileBMD);
					
					metaTile.setTile(tileX,tileY,new TileData(tileIndex));
				}
			}
			
			metaTiles[metaTiles.length]=metaTile;
			
			return metaTile;
		}

	}
	
}
