package HTools {
	
	import flash.events.*;
	import flash.display.*;
	import flash.text.TextField;
	
	public class KeyboardCodeDetector {
		
		private var stage:Stage;
		
		private var codes:Object;
		private var longestCode:uint;
		
		public var defaultListener:Function;
		
		public var ignoreTextFields:Boolean=true;
		
		private var codeBuff:String="";

		public function KeyboardCodeDetector(stage:Stage) {
			this.stage=stage;
			
			stage.addEventListener(KeyboardEvent.KEY_DOWN,typed);
			
			codes={};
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
			
			if(!e.charCode) return;//modifier keys don't count
			
			codeBuff=codeBuff+String.fromCharCode(e.charCode);
			if(codeBuff.length>longestCode) {
				codeBuff=codeBuff.substr(codeBuff.length-longestCode);
			}
			
			for(var code:String in codes) {
				if(code.length>codeBuff.length) continue;
				var candidate:String=codeBuff.substr(codeBuff.length-code.length);
				
				if(candidate==code) {
					codes[code]();
					return;
				}
			}
			
			if(Boolean(defaultListener)) defaultListener(codeBuff);
			
			//trace(codeBuff);
		}

	}
	
}
