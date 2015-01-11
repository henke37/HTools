package HTools.Starling {
	import starling.display.*;
	import starling.textures.Texture;
	
	import flash.display.FrameLabel;
	
	/** A sequence of images to show. */
	public class ImageSequence {
		
		public var frames:Vector.<FrameEntry>;
		
		internal var scaleFactor:Number;
		public var smoothing:String="linear";
		
		public var forwardLoopPoint:uint=0;
		private var _backwardsLoopPoint:int=-1;

		public function ImageSequence(frames:Vector.<FrameEntry>=null,scaleFactor:Number=1,labels:Array=null) {
			if(frames) {
				this.frames=frames;
			} else {
				this.frames=new Vector.<FrameEntry>();
			}
			this.scaleFactor=scaleFactor;
			
			if(labels) {
				loadLabels(labels);
			}
		}
		
		/** The number of frames in the animation. */
		public function get length():uint { return frames.length; }
		
		public function loadLabels(labels:Array):void {
			for each(var lbl:FrameLabel in labels) {
				frames[lbl.frame-1].name=lbl.name;
			}
		}
		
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
				//frame.tex=null;//not needed when dumping the entire vector after the loop
			}
			frames.length=0;
		}
		
		public function get backwardsLoopPoint():uint {
			if(_backwardsLoopPoint==-1) return frames.length-1;
			return _backwardsLoopPoint;
		}
		
		public function set backwardsLoopPoint(p:uint):void {
			_backwardsLoopPoint=p;
		}
		
		public function get hasAutoBackwardsLoopPoint():Boolean {
			return _backwardsLoopPoint==-1;
		}
		public function set hasAutoBackwardsLoopPoint(f:Boolean):void {
			if(f) _backwardsLoopPoint=-1;
			if(_backwardsLoopPoint==-1)	_backwardsLoopPoint=backwardsLoopPoint;
		}

	}
	
}