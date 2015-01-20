package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.Texture;
	
	import HTools.Math.sgn;
	
	public class ImageSequenceInstance extends Sprite {
		
		public static const ANIMATION_COMPLETE:String="AnimationComplete";
		
		public var sequence:ImageSequence;
		
		private var img:Image;
		
		private var _currentFrameIndex:int;
		private var delayCounter:uint=1;
		
		public var loop:Boolean=true;
		public var stepRate:int=1;
		public var playing:Boolean=true;
		
		public var stopOnNextStopFrame:Boolean=false;

		public function ImageSequenceInstance(seq:ImageSequence,startFrame:uint=0) {
			sequence=seq;
			_currentFrameIndex=-1;
			initFrame(startFrame);
		}
		
		/** Updates the animation one step. */
		public function tick():void {
			if(!playing) return;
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
						stop();
					} else if(next<0) {
						dispatchEventWith(ANIMATION_COMPLETE);
						next=0;
						stop();
					}
				}
			}
			initFrame(next);
		}
		
		public function skipToNextStopFrame():void {
			stopOnNextStopFrame=true;
			for(var frameNum:int=_currentFrameIndex;;frameNum=(frameNum+1)%sequence.frames.length) {
				var frame:FrameEntry=sequence.frames[frameNum];
				if(frame.stopFrame) {
					initFrame(frameNum);
					return;
				}
			}
		}
		
		private function initFrame(frameNr:uint):void {
			var oldFrame:FrameEntry=_currentFrameIndex==-1?null:sequence.frames[_currentFrameIndex];
			var frame:FrameEntry=sequence.frames[frameNr];
			
			_currentFrameIndex=frameNr;
			
			if(frame!=oldFrame) {
				
				if(frame.tex.width==0 || frame.tex.height==0) {
					if(img) {
						img.visible=false;
					}
					//no return, we need to run the code at the end of the function
				} else {
				
					if(!img) {
						img=new Image(frame.tex);
						addChild(img);
					} else {
						img.visible=true;
						img.texture=frame.tex;
						img.readjustSize();
					}
					img.x=frame.xOffset;
					img.y=frame.yOffset;
					
					img.scaleX=sequence.scaleFactor;
					img.scaleY=sequence.scaleFactor;
					img.smoothing=sequence.smoothing;
				}
			}
			
			delayCounter=frame.delay;
			
			if(stopOnNextStopFrame && frame.stopFrame) {
				stop();
			}
		}
		
		public function stop():void {
			playing=false;
		}
		
		public function play():void {
			playing=true;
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
			initFrame(i);
		}
		public function get currentFrameIndex():uint { return _currentFrameIndex; }
		
		public function get currentFrameEnt():FrameEntry { return sequence.frames[_currentFrameIndex]; }

	}
	
}
