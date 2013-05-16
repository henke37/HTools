package HTools.Starling {
	
	public class AnimatedTileInstance {
		private var delay:uint;
		private var currentFrame:uint;
		
		private var animation:AnimatedTile;
		private var tileMap:TileMap;
		
		public var flipX:Boolean;
		public var flipY:Boolean;
		
		public var startX:uint;
		public var startY:uint;

		public function AnimatedTileInstance(animation:AnimatedTile,tileMap:TileMap,startX:uint,startY:uint,flipX:Boolean=false,flipY:Boolean=false) {
			this.animation=animation;
			this.tileMap=tileMap;
			
			if(startX+animation.frames[0].metaTile.width>=tileMap.width) throw new RangeError("Can't place an animated tile out of bounds!");
			if(startY+animation.frames[0].metaTile.height>=tileMap.height) throw new RangeError("Can't place an animated tile out of bounds!");
			
			this.startX=startX;
			this.startY=startY;
			
			this.flipX=flipX;
			this.flipY=flipY;
		}
		
		public function tick(fullUpdate:Boolean=true):void {
			if(delay) {
				delay--;
				return;
			}
			
			currentFrame++;
			
			if(currentFrame>=animation.frames.length) {
				currentFrame=animation.loopStart;
			}
			
			var frame:AnimatedTileFrame=animation.frames[currentFrame];
			delay=frame.delay;
			
			if(fullUpdate) {
				frame.metaTile.writeToTileMap(tileMap,startX,startY,flipX,flipY);
			}
		}

	}
	
}
