package HTools.Math.Random {
	
	public class PRNG {

		public function PRNG() {
			// constructor code
		}
		
		public function set seed(s:uint):void {}
		public function get seed():uint {return 0;}
		
		public function get raw32():uint { return 0; }
		
		public function clone():PRNG { return null; }

	}
	
}
