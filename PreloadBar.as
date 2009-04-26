package HTools {
	import flash.display.*;
	import flash.events.*;
	
	//gotchas:
	//The symbol instance needs an instance name
	
	
	public class PreloadBar extends MovieClip {
		var enterframeListner;
		public function PreloadBar() {
			enterframeListner=addEventListener(flash.events.Event.ENTER_FRAME,EF,false,0,true);
		}
		
		public function EF(e:Event) {
			scaleX=root.loaderInfo.bytesLoaded/root.loaderInfo.bytesTotal;
		}
	}
}