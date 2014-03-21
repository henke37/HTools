package HTools.Math.Random {
	
	public class LCG extends PRNG {

		private var _seed:uint;
		
		private var c:uint,a:uint;

		public function LCG(a:uint,c:uint) {
			this.a=a;
			this.c=c;
		}
		
		public override function set seed(s:uint):void { _seed=s}
		public override function get seed():uint {return _seed;}
		
		public override function get raw32():uint {
			_seed=_seed*a+c;
			return _seed;
		}
		
		public override function clone():PRNG {
			var o:LCG=new LCG(a,c);
			o.seed=_seed;
			return o;
		}

	}
	
}
