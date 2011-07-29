package HTools {
	
	import flash.display.*;

	public class SmartSized extends Sprite {
	
		protected var _height:Number;
		protected var _width:Number;
		
		protected var minHeight:Number=0;
		protected var minWidth:Number=0;

		public function SmartSized() {
			
		}
		
		//overrides needed to kill the scaling
		
		public override function get width():Number {
			return _width;
		}
		
		public override function set width(w:Number):void {
			if(w<=minWidth) throw new RangeError();
			_width=w;
		}
		
		public override function get height():Number {
			return _height;
		}
		
		public override function set height(h:Number):void {
			if(h<=minHeight) throw new RangeError();
			_height=h;
		}

	}
	
}
