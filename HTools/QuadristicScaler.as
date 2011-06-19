package HTools {
	
	public class QuadristicScaler implements Scaler {
		
		public var a:Number;
		public var b:Number;
		public var c:Number;

		public function QuadristicScaler(a:Number,b:Number,c:Number) {
			this.a=a;
			this.b=b;
			this.c=c;
		}

		public function scale(x:Number):Number {return a*x*x+b*x+c;}
		
		public function unscale(y:Number):Number {return (-b+Math.sqrt(b*b-4*a*(c-y)))/(2*a);	}

	}
	
}
