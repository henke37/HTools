package HTools.FLVPlaybackComponents {
	
	import flash.display.*;
	import flash.events.*;
	
	public class PlayPauseButton extends MovieClip {
		
		public function SeekBar() {
		}
		
		public function set playing (p:Boolean) {
			play_btn.visible=!p;
			pause_btn.visible=p;
		}
	}
}