package HTools.Starling {
	import starling.display.*;
	import starling.textures.*;
	
	public class TileDisplay extends Sprite {
		
		private var img:Image;
		private var tileSet:TileSet;
		
		public function TileDisplay(tileSet:TileSet) {
			this.tileSet=tileSet;
			
			const defTex:Texture=tileSet.getTileTex(0);
			
			img=new Image(defTex);
			addChild(img);
		}
		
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
				img.x=tileSet.tileWidth;
			} else {
				img.scaleX=1;
				img.x=0;
			}
			
			if(tileData.flipY) {
				img.scaleY=-1;
				img.y=tileSet.tileHeight;
			} else {
				img.scaleY=1;
				img.y=0;
			}
		}

	}
	
}
