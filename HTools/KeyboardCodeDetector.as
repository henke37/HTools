package HTools {
	
	import flash.events.*;
	import flash.display.*;
	import flash.text.TextField;
	import flash.ui.*;
	
	public class KeyboardCodeDetector {
		
		private var stage:Stage;
		
		private var codes:Object;
		private var longestCode:uint;
		
		public var defaultListener:Function;
		
		public var ignoreTextFields:Boolean=true;
		
		public var debugCodes:Boolean;
		
		private var codeBuff:String="";
		
		public var lastMatch:String;

		public function KeyboardCodeDetector(stage:Stage) {
			this.stage=stage;
			
			codes={};
			
			enable();
		}
		
		public function enable():void {
			stage.addEventListener(KeyboardEvent.KEY_DOWN,typed);
		}
		
		public function disable():void {
			stage.removeEventListener(KeyboardEvent.KEY_DOWN,typed);
		}
		
		public function addCode(code:String,listener:Function):void {
			codes[code]=listener;
			if(code.length>longestCode) longestCode=code.length;
		}
		
		public function removeCode(code:String):void {
			delete codes[code];
		}
		
		private function typed(e:KeyboardEvent):void {
			if(ignoreTextFields && e.target is TextField) return;
			
			var typedChar:String;
			
			if(e.keyCode==Keyboard.LEFT) {
				typedChar="←";
			} else if(e.keyCode==Keyboard.RIGHT) {
				typedChar="→";
			} else if(e.keyCode==Keyboard.UP) {
				typedChar="↑";
			} else if(e.keyCode==Keyboard.DOWN) {
				typedChar="↓";
			} else if(e.keyCode==Keyboard.CAPS_LOCK) {
				typedChar="⇫";
			} else if(e.keyCode==Keyboard.SHIFT) {
				typedChar="⇑";
			} else if(e.keyCode==Keyboard.CONTROL) {
				typedChar="␑";
			} else if(e.keyCode==177) {//prev
				typedChar="⇤";
			} else if(e.keyCode==176) {//next
				typedChar="⇥";
			} else if(e.keyCode==179) {//play
				typedChar="▶";
			} else if(e.keyCode==178) {//stop
				typedChar="■";
			} else if(e.keyCode==Keyboard.ENTER) {
				typedChar="⏎";
			} else if(e.keyCode==Keyboard.BACKSPACE) {
				typedChar="⌫";
			} else if(!e.charCode) {
				trace("unknown key!",e.keyCode);
				typedChar="�";
			} else {
				typedChar=String.fromCharCode(e.charCode);
			}
			
			codeBuff=codeBuff+typedChar;
			if(codeBuff.length>longestCode) {
				codeBuff=codeBuff.substr(codeBuff.length-longestCode);
			}
			
			if(debugCodes) trace(codeBuff);
			
			for(var code:String in codes) {
				if(code.length>codeBuff.length) continue;
				var candidate:String=codeBuff.substr(codeBuff.length-code.length);
				
				if(candidate==code) {
					lastMatch=code;
					codes[code]();
					return;
				}
			}
			
			if(Boolean(defaultListener)) defaultListener(codeBuff);
			
			
		}

	}
	
}
