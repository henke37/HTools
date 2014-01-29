package HTools.Starling.Tilemap {
	
	/** An animated tile */
	public class AnimatedTile {
		
		/** The frames in the animation */
		public var frames:Vector.<AnimatedTileFrame>;
		/** The restart position for the animation once the last frame is done */
		public var loopStart:uint;
		
		/** The attribute object for the animation, if any */
		public var attributes:Object;

		/** Creates a new AnimatedTile */
		public function AnimatedTile() {
			frames=new Vector.<AnimatedTileFrame>();
		}
		
		/** The number of frames in the animation */
		public function get length():uint { return frames.length; }
		
		/** Creates a new instance of the AnimatedTile
		@param tileMap The tilemap to play the animation on
		@param startX The left corner where the animation is located
		@param startY The top edge where the animation is located
		@param flipX Mirror the animation x wise
		@param flipY Mirror the animation y wise
		*/
		public function instantiate(tileMap:TileMap,startX:uint,startY:uint,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0):AnimatedTileInstance {
			var inst:AnimatedTileInstance=new AnimatedTileInstance(this,tileMap,startX,startY,flipX,flipY,rotation);
			return inst;
		}

	}
	
}
