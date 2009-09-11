package HTools {
	
	import flash.events.*;
	import flash.display.*;
	import flash.ui.*;
	import flash.utils.*;
	
	public class Cursor extends MovieClip {
		
		protected var _hidden:Boolean=false;
		protected var resetTimer:Timer;
		protected var _systemCursor:Boolean=true;
		protected var s:Stage;
		
		public function Cursor(_s:Stage) {
			s=_s;

			resetTimer=new Timer(2000);
			systemCursor=false;
			
		}
		
		private function fixCursor(e:TimerEvent) {
			Mouse.hide();
		}
		
		public function set systemCursor(m:Boolean) {
			if(m==_systemCursor) {
				return;
			}
			
			if(!m) {
				resetTimer.start();
				resetTimer.addEventListener(TimerEvent.TIMER,fixCursor,false,0,true);
				Mouse.hide();
				s.addChild(this);
				s.addEventListener(MouseEvent.MOUSE_MOVE,moving,false,-20,true);
				s.addEventListener(Event.ADDED,stealTop,false,0,true);
				x=s.mouseX;
				y=s.mouseY;
			} else {
				resetTimer.stop();
				
				s.removeEventListener(MouseEvent.MOUSE_MOVE,moving,false);
				s.removeEventListener(Event.ADDED,stealTop,false);
				
				Mouse.show();
				s.removeChild(this);
				
			}
			_systemCursor=m;
		}

		public function get systemCursor():Boolean {
			return _systemCursor;
		}
		
		private function moving(e:MouseEvent) {
			x=e.stageX;
			y=e.stageY;
			e.updateAfterEvent();
		}
		
		private function stealTop(e:Event) {
			s.setChildIndex(this,s.numChildren-1);
		}
	}
}