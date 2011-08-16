package HTools.FPS {

	import flash.display.*;
	import flash.events.*;
	import flash.utils.*;

	public class FPSCounter extends Sprite {
	
		private var framesSoFar:uint;
		private var interval:uint;
		public  var FPS:Number;
		public  var frameSkip:uint;
		private var framesEnteredSinceRender:uint;
		private var timer:Timer;
		private var _stage:Stage;
		
		public static const FPSUPDATE:String = "fpsupdate";
	
		public function FPSCounter(s:Stage,interval_p:uint=1000) {
			_stage=s;
			_stage.addChild(this);
			addEventListener(Event.ENTER_FRAME,eframe,false,0,true);
			addEventListener(Event.RENDER,framecounter,false,0,true);
			
			timer=new Timer(interval=interval_p);
			timer.addEventListener(flash.events.TimerEvent.TIMER,timeout,false,0,false);
			timer.start();
			FPS=0;
		}
		
		private function eframe(e:Event):void {
			_stage.invalidate();
			framesEnteredSinceRender++;
		}
	
		private function framecounter(e:Event):void {
			framesSoFar++;
			frameSkip=framesEnteredSinceRender-1
			framesEnteredSinceRender=0;
		}
	
		private function timeout(e:TimerEvent):void {
			FPS=framesSoFar/(interval/1000);
			framesSoFar=0;
			dispatchEvent(new Event(FPSUPDATE,false,false));
		}
	
	}

}