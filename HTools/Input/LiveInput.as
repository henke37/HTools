package HTools.Input {
	import flash.display.*;
	import flash.events.*;
	import flash.ui.*;
	
	public class LiveInput extends BaseInput {
		
		private var stage:Stage;
		private var keyMap:Object;
		
		private var _active:Boolean;
		
		private var liveKeys:uint;
		private var liveMouseDown:Boolean;

		public function LiveInput(s:Stage) {
			if(!s) throw new ArgumentError("A valid stage reference is required!");
			stage=s;
			activate();
		}
		
		private function activate():void {
			_active=true;
			stage.addEventListener(KeyboardEvent.KEY_DOWN,kEvent);
			stage.addEventListener(KeyboardEvent.KEY_UP,kEvent);
			stage.addEventListener(MouseEvent.MOUSE_DOWN,mEvent);
			stage.addEventListener(MouseEvent.MOUSE_UP,mEvent);
		}
		
		private function deactivate():void {
			_active=false;
			stage.removeEventListener(KeyboardEvent.KEY_DOWN,kEvent);
			stage.removeEventListener(KeyboardEvent.KEY_UP,kEvent);
			stage.removeEventListener(MouseEvent.MOUSE_DOWN,mEvent);
			stage.removeEventListener(MouseEvent.MOUSE_UP,mEvent);
		}
		
		public function get active():Boolean { return _active; }
		public function set active(a:Boolean):void {
			if(a==_active) return;
			if(a) {
				activate();
			} else {
				deactivate();
			}
		}
		
		private function mEvent(e:MouseEvent):void {
			liveMouseDown=e.type==MouseEvent.MOUSE_DOWN;
		}
		
		private function kEvent(e:KeyboardEvent):void {
			if(!(e.keyCode in keyMap)) return;
			var keyFlag:uint=keyMap[e.keyCode];
			
			if(e.type==KeyboardEvent.KEY_DOWN) {
				liveKeys|=keyFlag;
			} else {//must be key up
				liveKeys&= ~keyFlag;
			}
		}
		
		protected override function readNextFrame():void {
			currentKeys=liveKeys;
			mouseDown=liveMouseDown;
			mouseX=stage.mouseX;
			mouseY=stage.mouseY;
		}
		
		public function loadKeyboardMap(mapXML:XML):void {
			keyMap= {};
			for each(var keyXML:XML in mapXML.key) {
				var keyCode:uint;
				if(keyXML.@keyName.length()>0) {
					var keyName:String=keyXML.@keyName;
					if(!(keyName in Keyboard)) throw new ArgumentError("Unknown keyname \""+keyName+"\"found!");
					keyCode=Keyboard[keyName];
				} else {
					keyCode=parseInt(keyXML.@keyCode);
				}
				var keyID:int=parseInt(keyXML.@id);
				if(keyID<0 || keyID>31) throw new RangeError("Invalid keyID!");
				var keyFlag:uint=1<<keyID;
				keyMap[keyCode]=keyFlag;
			}
		}

	}
	
}
