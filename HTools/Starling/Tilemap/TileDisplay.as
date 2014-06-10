package HTools.Starling.Tilemap {
	import starling.display.*;
	import starling.textures.*;
	
	/** Displays a single tile from a tileset */
	public class TileDisplay extends Sprite {
		
		private var img:Image;
		private var tileSet:TileSet;
		
		/** Creates a new TileDisplay
		@param tileSet The TileSet to use */
		public function TileDisplay(tileSet:TileSet) {
			this.tileSet=tileSet;
			
			const defTex:Texture=tileSet.getTileTex(0);
			
			img=new Image(defTex);
			img.smoothing=TextureSmoothing.NONE;
			img.pivotX=tileSet.tileWidth/2;
			img.pivotY=tileSet.tileHeight/2;
			img.x=tileSet.tileWidth*0.5;
			img.y=tileSet.tileHeight*0.5;
			img.blendMode=tileSet.transparent?BlendMode.NORMAL:BlendMode.NONE;
			addChild(img);
		}
		
		/** Sets the TileData to show
		@param tileData The TileData to show */
		public function applyTileData(tileData:TileData):void {
			
			if(!tileData) {
				visible=false;
				return;
			}
			visible=true;
			
			var tileTex:Texture=tileSet.getTileTex(tileData.tileId);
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
		}

	}
	
}
