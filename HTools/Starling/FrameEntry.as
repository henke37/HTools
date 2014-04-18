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
		
		/** The delay before showing the next frame. This includes the initial frame the frame is shown.
		A value of zero will skip it. Do <em>not</em> have all frames in an animation in skip mode.*/
		public var delay:uint=1;
		
		/** Is this an stop target frame? */
		public var stopFrame:Boolean=false;
		
		/** The name of the frame */
		public var name:String
		
		/** User data extension point */
		public var extData:*;

		public function FrameEntry() {
			// constructor code
		}

	}
	
}
