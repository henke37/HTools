package HTools.Starling.Tilemap {
	import flash.display.*;
	import flash.geom.*;
	
	/** A TileSet that supports MetaTiles */
	public class MetaTileSet extends TileSet {
		
		/** The MetaTiles in this tileset */
		public var metaTiles:Vector.<MetaTile>;
		/** The AnimatedTiles in this tileset */
		public var animations:Vector.<AnimatedTile>;

		/** Creates a new MetaTileSet */
		public function MetaTileSet(tileWidth:int=32,tileHeight:int=32) {
			super(tileWidth,tileHeight);
			metaTiles=new Vector.<MetaTile>();
			animations=new Vector.<AnimatedTile>();
		}
		
		/** Adds a vector shape as either a MetaTile or an AnimatedTile depending on if it is a MovieClip or not
		@param drawing The vector shape to add
		@param atts The attribute object for the drawing object, if any
		@return The created MetaTile or AnimatedTile
		*/
		public function addDrawing(drawing:DisplayObject,atts:Object=null):Object {
			if(drawing is MovieClip) {
				return drawMC(MovieClip(drawing),atts);
			} else {
				return buildAndAddMetaTileFromDisplayObject(drawing,atts);
			}
		}
		
		/** Builds an AnimatedTile from a MovieClip
		@param drawing The MovieClip to convert
		@param atts The attribute object for the animation, if any
		@throws Error Can't add to an uploaded tileset!
		*/
		public function drawMC(drawing:MovieClip,atts:Object=null):AnimatedTile {
			var anim:AnimatedTile=new AnimatedTile();
			const frameC:uint=drawing.totalFrames-1;
			anim.frames.length=frameC;
			
			drawing.gotoAndStop(1);
			
			for(var frameNr:uint=0;frameNr<frameC;++frameNr) {
				var bmd:BitmapData=new BitmapData(drawing.width,drawing.height,transparent,bmdFillColor);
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
		
		/** Builds a MetaTile from a DisplayObject
		@param drawing The DisplayObject to build the MetaTile from
		@param atts The attribute object for the MetaTile, if any
		@return The created MetaTile
		@throws Error Can't add to an uploaded tileset!
		*/
		public function buildAndAddMetaTileFromDisplayObject(drawing:DisplayObject,atts:Object=null):MetaTile {
			var bmd:BitmapData=new BitmapData(drawing.width,drawing.height,transparent,bmdFillColor);
			bmd.draw(drawing);
			return buildAndAddMetaTileFromBitmapData(bmd,atts);
		}

		/** Builds a MetaTile from a BitmapData
		@param baseBMD The BitmapData to build the MetaTile from
		@param atts The attribute object for the MetaTile, if any
		@return The created MetaTile
		@throws Error Can't add to an uploaded tileset!
		*/
		public function buildAndAddMetaTileFromBitmapData(baseBMD:BitmapData,atts:Object=null):MetaTile {
			var tilesX:uint=Math.ceil(baseBMD.width/tileWidth);
			var tilesY:uint=Math.ceil(baseBMD.height/tileHeight);
			
			var metaTile:MetaTile=new MetaTile(tilesX,tilesY);
			
			var src:Rectangle=new Rectangle(0,0,tileWidth,tileHeight);
			const dst:Point=new Point();
			
			const subAttMap:Array=atts.subTileAttributes;
			
			for(var tileY:uint=0;tileY<tilesY;++tileY) {
				src.y=tileY*tileHeight;
				for(var tileX:uint=0;tileX<tilesX;++tileX) {
					src.x=tileX*tileWidth;
					
					if(subAttMap) {
						var subAtts:Object=subAttMap[uint(tileX+tileY*metaTile.width)]
						if("skip" in subAtts && subAtts.skip) {
							metaTile.setTile(tileX,tileY,null);
							continue;
						}
					}
					
					var tileBMD:BitmapData=new BitmapData(tileWidth,tileHeight,transparent,bmdFillColor);
					tileBMD.copyPixels(baseBMD,src,dst,null,null,transparent);
					
					var tile:TileSetTileData=addTile(tileBMD,atts);
					
					metaTile.setTile(tileX,tileY,new TileData(tile.index));
				}
			}
			
			markMetaSubtiles(metaTile,atts);
			
			metaTiles[metaTiles.length]=metaTile;
			
			return metaTile;
		}
		
		/** Adds a vector shape as either a MetaTile or an AnimatedTile depending on if it is a MovieClip or not
		@param attributes The attribute object for the drawing object
		@return The created MetaTile or AnimatedTile
		*/
		public function addTileByAttributes(attributes:Object):Object{
			var metaTileClass:Class=attributes.cl;
			var drawing:DisplayObject=new metaTileClass();
			
			return addDrawing(drawing,attributes);
		}
		
		protected function markMetaSubtiles(metaTile:MetaTile,attributes:Object):void {
			if(!("subTileAttributes" in attributes)) return;
			for(var tileY:uint=0;tileY<metaTile.height;++tileY) {
				for(var tileX:uint=0;tileX<metaTile.width;++tileX) {
					var tileData:TileData=metaTile.tileAt(tileX,tileY);
					if(!tileData) continue;
					
					var tile:TileSetTileData=tiles[tileData.tileId];
					tile.attributes=attributes["subTileAttributes"][uint(tileX+tileY*metaTile.width)];
				}
			}
		}

	}
	
}
