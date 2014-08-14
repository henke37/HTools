package HTools.Math.Random {
	
	public class PRNG {

		public function PRNG() {
			// constructor code
		}
		
		public function set seed(s:uint):void {}
		public function get seed():uint {return 0;}
		
		public function get raw32():uint { return 0; }
		
		public function get fract():Number { return raw32/0xFFFFFFFF; }
		
		public function randFloat(min:Number,max:Number):Number {
			return Number(raw32/0xFFFFFFFF)*(max-min)+min;
		}
		
		public function clone():PRNG { return null; }

	}
	
}
