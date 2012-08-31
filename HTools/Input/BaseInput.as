package HTools.Input {
	import flash.events.EventDispatcher;
	
	public class BaseInput extends EventDispatcher {
		
		public var currentKeys:uint;
		private var prevKeys:uint;
		
		public var mouseX:Number;
		public var mouseY:Number;
		public var mouseDown:Boolean;
		
		private var mousePrevDown:Boolean;

		public function BaseInput() {
			// constructor code
		}
		
		public function reset():void {
			prevKeys=0;
			mousePrevDown=false;
		}
		
		public final function nextFrame():void {
			prevKeys=currentKeys;
			mousePrevDown=mouseDown;
			readNextFrame();
		}
		
		protected function readNextFrame():void {}
		
		public function keyDown(id:uint):Boolean {
			return Boolean(currentKeys & (1<<id));
		}
		
		public function keyReleased(id:uint):Boolean {
			return Boolean((prevKeys & ~currentKeys) & (1<<id));
		}
		
		public function keyHit(id:uint):Boolean {
			return Boolean((currentKeys & ~prevKeys) & (1<<id));
		}
		
		public function keyHeld(id:uint):Boolean {
			return Boolean((currentKeys & prevKeys) & (1<<id));
		}
		
		public function get mouseReleased():Boolean { return !mouseDown && mousePrevDown; }
		public function get mouseHit():Boolean { return mouseDown && !mousePrevDown; }

	}
	
}
