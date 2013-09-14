package HTools.Starling {
	import flash.geom.Rectangle;
	import starling.textures.Texture;
	
	/** A single frame in an ImageSequence */
	public class FrameEntry {

		/** The texture to use for drawing the frame. */
		public var tex:Texture;
		
		internal var rect:Rectangle;
		
		/** The x offset to apply to the frame when displaying it */
		public var xOffset:Number;
		/** The y offset to apply to the frame when displaying it */
		public var yOffset:Number;
		
		public var delay:uint=1;

		public function FrameEntry() {
			// constructor code
		}

	}
	
}
