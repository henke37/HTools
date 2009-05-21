package HTools.Math{

	public class Complex {

		public var im:Number;
		public var real:Number;

		public function Complex(r:Number=0,i:Number=0) {
			im=i;
			real=r;
		}

		public function get mod():Number {
			return Math.sqrt(im*im+real*real);
		}
		
		public function set mod(m:Number) {
			var p:Number=phase;
			im=Math.sin(p)*m;
			real=Math.cos(p)*m;		
		}
		
		public function set phase(p:Number) {
			var m=mod;
			im=Math.sin(p)*m;
			real=Math.cos(p)*m;
		}
		
		public function get phase():Number {
			return Math.atan2(im,real);
		}

		public function add(x:Complex) {
			im+=x.im;
			real+=x.real;
		}

		public function sub(x:Complex) {
			im-=x.im;
			real-=x.real;
		}

		public function mul(x:Complex) {
			var realT:Number=x.real*real-x.im*im;
			im=x.real*im+x.im*real;
			real=realT;
		}
		
		public function div(x:Complex) {
			var divisor:Number=x.real*x.real+x.im*x.im;
			var realT:Number=(real*x.real+im*x.im)/divisor;
			im=(im*x.real-real*x.im)/divisor;
		}
		
		public function intDiv(x:Number) {
			im/=x;
			real/=x;
		}
		
		public function neg():void {
			im=-im;
			real=-real;
		}
		
		public function clone():Complex {
			return new Complex(real,im);
		}
		
		public function toString() {
			return real+"+i"+im;
		}
	}
}