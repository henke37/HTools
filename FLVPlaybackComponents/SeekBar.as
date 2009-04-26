package HTools.FLVPlaybackComponents {
	
	import flash.display.*;
	import flash.events.*;
	import flash.media.*;
	
	public class SeekBar extends MovieClip {
		
		var realSound:Sound;
		
		public function SeekBar() {
			stop();
		}
		
		public function set sound(s:Sound) {
			if(s==realSound) return;
			if(realSound) {
				realSound.removeEventListener(ProgressEvent.PROGRESS,onProgress,false);
			}
			realSound=s;
			s.addEventListener(ProgressEvent.PROGRESS,onProgress,false,0,true);
			
			loading=s.bytesLoaded/s.bytesTotal;
		}
		
		public function set position (pos:Number) {
			slider.x=progress_mc.x+progress_mc.width*pos;
		}
		public function set loading (pos:Number) {
			progress_mc.scaleX=pos;
		}
		
		private function onProgress(e:ProgressEvent) {
			loading=e.bytesLoaded/e.bytesTotal;
		}
	}
}