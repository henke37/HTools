package HTools.FPS {
	import FPSCounter;
	import flash.display.Stage;
	import flash.events.Event;
	import flash.display.StageQuality;
	import flash.display.DisplayObject;
	
	public class QualityManager {
		
		private fpsCounter:FPSCounter;
		private stage:Stage;
		
		private lowload:uint;
		private highload:uint;
		
		public function QualityManager(ob:DisplayObject) {
			fpsCounter=new FPSCounter(ob,500);
			stage=ob.stage;
			highload=lowload=0;
			fpsCounter.addEventListener(FPSCounter.FPSUPDATE,update);
		}
	
		public function update(e:Event) {
			speedRatio=e.target.FPS/stage.frameRate;
			
			if(speedRatio<0.75) {
				highload++;
				lowload=0;
			} else if(speedRatio>0.95) {
				lowload++;
				highload=0;
			}
			
			if(highload>5) {
				lowerQuality();
				highload-=5;
			} else if(lowload>10) {
				lowload-=7;
				raiseQuality();
			}
		}
	}// end of class
}//end of package