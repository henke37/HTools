package HTools {
	
	import HTools.FPS.FPSCounter;
	import flash.events.Event;
	import flash.display.MovieClip;
	import flash.text.TextField;
	
	public class FrameRateDisplay extends MovieClip {
		
		private var counter:FPSCounter;
		public var fpsDisplay_txt:TextField;
		
		public function update(e:Event):void {
			fpsDisplay_txt.text=e.target.FPS+"fps, skip: "+counter.frameSkip+", speedratio: "+(e.target.FPS/this.stage.frameRate).toPrecision(2);
		}
		
		public function FrameRateDisplay() {
			addEventListener(Event.ADDED_TO_STAGE,run);
			addEventListener(Event.REMOVED_FROM_STAGE,halt);
		}
		
		private function run(e:Event):void {			
			counter=new FPSCounter(stage);
			counter.addEventListener(FPSCounter.FPSUPDATE,update);
		}
		
		private function halt(e:Event):void {
			counter.removeEventListener(FPSCounter.FPSUPDATE,update);
		}
	}
}