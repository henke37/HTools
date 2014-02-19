package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.Texture;
	
	import HTools.Math.sgn;
	
	public class ImageSequenceInstance extends Sprite {
		
		public static const ANIMATION_COMPLETE:String="AnimationComplete";
		
		public var sequence:ImageSequence;
		
		private var img:Image;
		
		private var _currentFrameIndex:uint;
		private var delayCounter:uint=1;
		
		public var loop:Boolean=true;
		public var stepRate:int=1;

		public function ImageSequenceInstance(seq:ImageSequence) {
			sequence=seq;
		}
		
		/** Updates the animation one step. */
		public function tick():void {
			delayCounter--;
			if(delayCounter==0) {
				advanceFrame();
			}
		}
		
		/** Goes to the next frame in the animation, wraping around to the first one after the last one. */
		public function advanceFrame():void {
			var next:int=_currentFrameIndex+stepRate;
			if(next<0 || next>=sequence.frames.length) {
				if(loop) {
					var loopPoint:uint;
					if(stepRate<0) {
						loopPoint=sequence.backwardsLoopPoint;
					} else {
						loopPoint=sequence.forwardLoopPoint;
					}
						
					next=next%sequence.frames.length+loopPoint//-sgn(next);
					if(next<0) next+=sequence.frames.length;
				} else {
					if(next>=sequence.frames.length) {
						dispatchEventWith(ANIMATION_COMPLETE);
						next=sequence.frames.length-1;
					} else if(next<0) {
						dispatchEventWith(ANIMATION_COMPLETE);
						next=0;
					}
				}
			}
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
		
		public function get completed():Boolean {
			if(stepRate<0) {
				return _currentFrameIndex==0;
			} else {
				return _currentFrameIndex>=sequence.length-1;
			}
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
