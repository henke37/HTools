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

			//resetTimer=new Timer(2000);
			systemCursor=false;
			mouseEnabled=false;
			mouseChildren=false;
		}
		
		private function fixCursor(e:TimerEvent):void {
			Mouse.hide();
		}
		
		public function set systemCursor(m:Boolean):void {
			if(m==_systemCursor) {
				return;
			}
			
			if(!m) {
				//resetTimer.start();
				//resetTimer.addEventListener(TimerEvent.TIMER,fixCursor,false,0,true);
				Mouse.hide();
				s.addChild(this);
				s.addEventListener(MouseEvent.MOUSE_MOVE,moving,false,-20,true);
				//s.addEventListener(Event.ADDED,stealTop,false,0,true);
				s.addEventListener(MouseEvent.MOUSE_OUT,out,false,0,true);
				x=s.mouseX;
				y=s.mouseY;
			} else {
				//resetTimer.stop();
				
				s.removeEventListener(MouseEvent.MOUSE_MOVE,moving,false);
				//s.removeEventListener(Event.ADDED,stealTop,false);
				s.removeEventListener(MouseEvent.MOUSE_OUT,out,false);
				
				Mouse.show();
				s.removeChild(this);
				
			}
			_systemCursor=m;
		}

		public function get systemCursor():Boolean {
			return _systemCursor;
		}
		
		private function moving(e:MouseEvent):void {
			x=e.stageX;
			y=e.stageY;
			//s.addChild(this);
			Mouse.hide();
			//resetTimer.start();
			e.updateAfterEvent();
		}
		
		private function out(e:MouseEvent):void {
			if(e.target!=s) return;
			//resetTimer.stop();
			Mouse.show();
			s.removeChild(this);
		}
		
		private function stealTop(e:Event):void {
			s.setChildIndex(this,s.numChildren-1);
		}
	}
}