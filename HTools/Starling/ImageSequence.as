package HTools.Starling {
	import starling.display.*;
	import starling.textures.Texture;
	
	/** A sequence of images to show. */
	public class ImageSequence {
		
		internal var frames:Vector.<FrameEntry>;
		
		internal var scaleFactor:Number;
		public var smoothing:String="linear";

		public function ImageSequence(frames:Vector.<FrameEntry>=null,scaleFactor:Number=1) {
			if(frames) {
				this.frames=frames;
			} else {
				this.frames=new Vector.<FrameEntry>();
			}
			this.scaleFactor=scaleFactor;
		}
		
		/** The number of frames in the animation. */
		public function get length():uint { return frames.length; }
		
		/** Adds a frame to the image sequence */
		public function addFrame(frameEnt:FrameEntry):void {
			frames.push(frameEnt);
		}
		
		/** Spawns a new instance of the animation */
		public function spawn():ImageSequenceInstance {
			return new ImageSequenceInstance(this);
		}

		/** Disposes the image sequence and the used textures
		*/
		public function dispose():void {
			for each(var frame:FrameEntry in frames) {
				frame.tex.dispose();
			}
			frames.length=0;
		}

	}
	
}