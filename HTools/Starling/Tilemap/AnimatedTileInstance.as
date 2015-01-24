package HTools.Starling.Tilemap {
	
	/** An instance of an animated tile */
	
	public class AnimatedTileInstance {
		private var delay:uint;
		private var currentFrame:uint;
		
		public var animation:AnimatedTile;
		private var tileMap:TileMap;
		
		/** Mirror the animation x wise */
		public var flipX:Boolean;
		/** Mirror the animation y wise */
		public var flipY:Boolean;
		
		/** The left corner where the animation is located */
		public var startX:uint;
		/** The top edge where the animation is located */
		public var startY:uint;
		
		/** Rotate the meta tile
		<p><strong>This must be an enum, not a normal angle unit!</strong></p>
		**/
		public var rotation:uint;

		/** Creates a new instance of an AnimatedTile
		@param animation The animation to instantiate
		@param tileMap The tilemap to play the animation on
		@param startX The left corner where the animation is located
		@param startY The top edge where the animation is located
		@param flipX Mirror the animation x wise
		@param flipY Mirror the animation y wise
		*/
		public function AnimatedTileInstance(animation:AnimatedTile,tileMap:TileMap,startX:uint,startY:uint,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0) {
			this.animation=animation;
			this.tileMap=tileMap;
			
			if(startX+animation.frames[0].metaTile.width>=tileMap.width) throw new RangeError("Can't place an animated tile out of bounds!");
			if(startY+animation.frames[0].metaTile.height>=tileMap.height) throw new RangeError("Can't place an animated tile out of bounds!");
			
			this.startX=startX;
			this.startY=startY;
			
			this.flipX=flipX;
			this.flipY=flipY;
			
			this.rotation=rotation;
		}
		
		public function clone(newTileMap:TileMap=null):AnimatedTileInstance {
			newTileMap||=tileMap;
			return new AnimatedTileInstance(animation,newTileMap,startX,startY,flipX,flipY,rotation);
		}
		
		/** Updates the animation
		@param fullUpdate Update the tilemap if true
		*/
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
				var metaInstance:MetaTileInstance=frame.metaTile.instantiate(startX,startY,flipX,flipY,rotation);
				metaInstance.animInst=this;
				metaInstance.writeToTileMap(tileMap);
			}
		}

	}
	
}
