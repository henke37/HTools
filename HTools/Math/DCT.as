package HTools.Math {
	
	public class DCT {
		
		private static const N:uint=8;

		public function DCT() {
			// constructor code
		}
		
		private static function singleForwardDCT(data:Vector.<int>,u:uint,v:uint):Number {
			var sum:Number=0;
						
			for(var y:uint=0;y<N;++y) {
				for(var x:uint=0;x<N;++x) {
					var val:Number=data[x+y*N];
					val*=Math.cos(Math.PI*(2*x+1)*u/(2*N));
					val*=Math.cos(Math.PI*(2*y+1)*v/(2*N));
					sum+=val;
				}
			}
			return 2/N*C(u)*C(v)*sum;
		}
		
		public static function forwardDCT(data:Vector.<int>):Vector.<int> {
			var o:Vector.<int>=new Vector.<int>();
			o.length=N*N;
			o.fixed=true;
			
			for(var y:uint=0;y<N;++y) {
				for(var x:uint=0;x<N;++x) {
					o[x+y*N]=singleForwardDCT(data,x,y);
				}
			}
			return o;
		}
		
		private static function singleInverseDCT(data:Vector.<int>,x:uint,y:uint):int {
			var sum:int=0;
			
			const N:uint=8;
			
			for(var u:uint=0;u<N;++u) {
				for(var v:uint=0;v<N;++v) {
					var val:Number=data[u+v*N];
					val*=C(u)*C(v);
					val*=Math.cos(Math.PI*(2*x+1)*u/(2*N));
					val*=Math.cos(Math.PI*(2*y+1)*v/(2*N));
					sum+=val;
				}
			}
			return sum*2/N;
		}
		
		public static function inverseDCT(data:Vector.<int>):Vector.<int> {
			var o:Vector.<int>=new Vector.<int>();
			o.length=N*N;
			o.fixed=true;
			
			for(var y:uint=0;y<N;++y) {
				for(var x:uint=0;x<N;++x) {
					o[x+y*N]=singleInverseDCT(data,x,y);
				}
			}
			return o;
		}
		
		public static function C(k:uint):Number {
			return k==0?1/Math.SQRT2:1;
		}

	}
	
}
