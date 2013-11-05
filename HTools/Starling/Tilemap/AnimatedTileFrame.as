package HTools.Starling.Tilemap {
	
	/** A frame in an AnimatedTile */	
	public class AnimatedTileFrame {
		
		/** The MetaTile for the frame */
		public var metaTile:MetaTile;
		/** The ammount of frames to show the tile */
		public var delay:uint;

		/** Creates a new AnimatedTileFrame instance
		@param metaTile The MetaTile for the frame
		@param delay The ammount of frames to show the tile */
		public function AnimatedTileFrame(metaTile:MetaTile=null,delay:uint=0) {
			this.metaTile=metaTile;
			this.delay=delay;
		}

	}
	
}
