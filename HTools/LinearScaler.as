package HTools {
	
	public class LinearScaler implements Scaler {

		public var k:Number;
		public var m:Number;

		public function LinearScaler(k:Number,m:Number) {
			this.k=k;
			this.m=m;
		}
		
		public function scale(x:Number):Number {
			return x*k+m;
		}
		
		public function unscale(y:Number):Number {
			return (y-m)/k;
		}

	}
	
}
