package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.Texture;
	
	public class ImageSequenceInstance extends Sprite {
		
		public var sequence:ImageSequence;
		
		private var img:Image;
		
		private var _currentFrameIndex:uint;
		private var delayCounter:uint=1;

		public function ImageSequenceInstance(seq:ImageSequence) {
			sequence=seq;
		}
		
		/** Updates the animation one step. */
		public function tick():void {
			delayCounter--;
			if(delayCounter==0) {
				nextFrame();
			}
		}
		
		/** Goes to the next frame in the animation, wraping around to the first one after the last one. */
		public function nextFrame():void {
			var next:uint=(_currentFrameIndex+1)%sequence.frames.length;
			currentFrameIndex=next;
		}
		
		private function initFrame(frameNr:uint):void {
			var frame:FrameEntry=sequence.frames[frameNr];
			
			if(!img) {
				img=new Image(frame.tex);
				addChild(img);
			} else {
				img.texture=frame.tex;
				img.readjustSize();
			}
			img.x=frame.xOffset;
			img.y=frame.yOffset;
			
			img.scaleX=sequence.scaleFactor;
			img.scaleY=sequence.scaleFactor;
			img.smoothing=sequence.smoothing;
			
			delayCounter=frame.delay;
		}
		
		/** The currently displayed frame*/
		public function set currentFrameIndex(i:uint):void {
			if(i==_currentFrameIndex) return;
			_currentFrameIndex=i;
			initFrame(i);
		}
		public function get currentFrameIndex():uint { return _currentFrameIndex; }
		
		public function get currentFrameEnt():FrameEntry { return sequence.frames[_currentFrameIndex]; }

	}
	
}
