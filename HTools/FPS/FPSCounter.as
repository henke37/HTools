package HTools.FPS {

	import flash.display.DisplayObject;
	import flash.events.TimerEvent;
	import flash.utils.Timer;
	import flash.events.EventDispatcher;
	import flash.events.Event;

	public class FPSCounter extends EventDispatcher {
	
		private var framesSoFar:uint;
		private var interval:uint;
		public  var FPS:Number;
		private var timer:Timer;
		
		public static const FPSUPDATE:String = "fpsupdate";
	
		public function FPSCounter(ob:DisplayObject,interval_p:uint=1000) {
			ob.addEventListener(flash.events.Event.ENTER_FRAME,framecounter,false,0,true);
			timer=new Timer(interval=interval_p);
			timer.addEventListener(flash.events.TimerEvent.TIMER,timeout,false,0,false);
			timer.start();
			FPS=0;
		}
	
		public function framecounter(e:Event) {
			framesSoFar++;
		}
	
		public function timeout(e) {
			FPS=framesSoFar/(interval/1000);
			framesSoFar=0;
			dispatchEvent(new Event(FPSUPDATE,false,false));
		}
	
	}

}