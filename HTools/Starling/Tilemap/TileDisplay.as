package HTools.Starling.Tilemap {
	import starling.display.*;
	import starling.textures.*;
	
	/** Displays a single tile from a tileset */
	public class TileDisplay extends Sprite {
		
		private var img:Image;
		private var _tileSet:TileSet;
		
		/** Creates a new TileDisplay
		@param tileSet The TileSet to use */
		public function TileDisplay(tileSet:TileSet) {
			this._tileSet=tileSet;
			
			img=new Image(defTex);
			img.smoothing=TextureSmoothing.NONE;
			setImgProps();
		
			addChild(img);
		}
		
		private function setImgProps():void {
			img.pivotX=_tileSet.tileWidth/2;
			img.pivotY=_tileSet.tileHeight/2;
			img.x=_tileSet.tileWidth*0.5;
			img.y=_tileSet.tileHeight*0.5;
			img.blendMode=_tileSet.transparent?BlendMode.NORMAL:BlendMode.NONE;
		}
		
		private function get defTex():Texture { return _tileSet.getTileTex(0); }
		
		public function set tileSet(ts:TileSet):void {
			_tileSet=ts;
			img.texture=defTex;
			img.readjustSize();
			setImgProps();
		}
		
		/** Sets the TileData to show
		@param tileData The TileData to show */
		public function applyTileData(tileData:TileData):void {
			
			if(!tileData) {
				visible=false;
				return;
			}
			visible=true;
			
			var tileTex:Texture=_tileSet.getTileTex(tileData.tileId);
			img.texture=tileTex;
			
			if(tileData.flipX) {
				img.scaleX=-1;
			} else {
				img.scaleX=1;
			}
			
			if(tileData.flipY) {
				img.scaleY=-1;
			} else {
				img.scaleY=1;
			}
			
			switch(tileData.rotation) {
				case TileData.ROTATE_NONE:
					img.rotation=0;
				break;
				
				case TileData.ROTATE_90:
					img.rotation=Math.PI*0.5;
				break;
				
				case TileData.ROTATE_180:
					img.rotation=Math.PI;
				break;
				
				case TileData.ROTATE_270:
					img.rotation=Math.PI*1.5;
				break;
			}
			
			var tinted:TintedTileData=tileData as TintedTileData;
			if(tinted) {
				img.setVertexColor(0,tinted.tint0);
				img.setVertexColor(1,tinted.tint1);
				img.setVertexColor(2,tinted.tint2);
				img.setVertexColor(3,tinted.tint3);
				
				img.setVertexAlpha(0,tinted.alpha0);
				img.setVertexAlpha(1,tinted.alpha1);
				img.setVertexAlpha(2,tinted.alpha2);
				img.setVertexAlpha(3,tinted.alpha3);
			}
		}

	}
	
}
