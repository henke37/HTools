package HTools.FLVPlaybackComponents {
	import flash.display.*;
	import flash.events.*;
	import flash.media.*;
	
	public class VolumeBar extends MovieClip {
		
		private var realVolume=1;
		public var sCh:SoundChannel;
		
		public function VolumeBar() {
			slider.buttonMode=true;
			slider.stop();
			updateSlider();
			slider.addEventListener(MouseEvent.MOUSE_DOWN,onDown,false,0,true);
			stage.addEventListener(MouseEvent.MOUSE_UP,onUp,false,0,true);
			
		}
		
		public function set volume(v:Number) {
			if(v>1) {
				v=1
			} else if(v<0) {
				v=0;
			}
			realVolume=v;
			if(sCh) {
				var sndTransform:SoundTransform=sCh.soundTransform;
				sndTransform.volume=v;
				sCh.soundTransform=sndTransform;
			}
			updateSlider();
			fullness_mc.fill_mc.scaleX=v;
		}
		
		public function get volume():Number {
			return realVolume;
		}
		
		public function updateSlider() {
			var xDif=upperEnd.x-lowerEnd.x;
			var yDif=upperEnd.y-lowerEnd.y;
			slider.x=xDif*realVolume+lowerEnd.x;
			slider.y=yDif*realVolume+lowerEnd.y;
		}
			
			
		private function onDown(e:MouseEvent) {
			stage.addEventListener(MouseEvent.MOUSE_MOVE,onMove,false,0,true);
		}
		
		private function onUp(e:MouseEvent) {
			stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMove,false);
		}
		
		private function onMove(e:MouseEvent) {
			var xDif=mouseX-lowerEnd.x;
			var xLength=upperEnd.x-lowerEnd.x;
			volume=xDif/xLength;
		}
	}
}