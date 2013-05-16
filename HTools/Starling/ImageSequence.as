package HTools.Starling {
	import starling.display.*;
	import starling.textures.Texture;
	
	public class ImageSequence extends Sprite {
		
		internal var frames:Vector.<FrameEntry>;
		
		private var img:Image;
		
		private var _currentFrameIndex:uint;

		public function ImageSequence(frames:Vector.<FrameEntry>=null) {
			if(frames) {
				this.frames=frames;
			} else {
				this.frames=new Vector.<FrameEntry>();
			}
		}
		
		public function tick():void {
			nextFrame();
		}
		
		public function nextFrame():void {
			var next:uint=(_currentFrameIndex+1)%frames.length;
			currentFrameIndex=next;
		}
		
		private function initFrame(frameNr:uint):void {
			var frame:FrameEntry=frames[frameNr];
			
			if(!img) {
				img=new Image(frame.tex);
				addChild(img);
			} else {
				img.texture=frame.tex;
				img.readjustSize();
			}
			img.x=frame.xOffset;
			img.y=frame.yOffset;
		}
		
		public function set currentFrameIndex(i:uint):void {
			if(i==_currentFrameIndex) return;
			_currentFrameIndex=i;
			initFrame(i);
		}
		public function get currentFrameIndex():uint { return _currentFrameIndex; }
		
		public function get length():uint { return frames.length; }
		
		public function addFrame(frameEnt:FrameEntry):void {
			frames.push(frameEnt);
		}

	}
	
}