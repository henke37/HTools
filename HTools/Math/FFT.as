package HTools.Math {
	
	import HTools.Math.Complex;
	import flash.utils.*;
	import flash.errors.*;
	
	public class FFT {
		
		
		
		public var values:Vector.<Complex>;
		
		private var exponentials:Vector.<Vector.<Complex> >;
		private var reverseExponentials:Vector.<Vector.<Complex> >;
		private var posMap:Vector.<uint>;
		private var invPosMap:Vector.<uint>;
		private var points:uint;
		private var logPoints:uint;
		
		private function buildExponentials(points:uint):void {
			
			var i:uint;
			
			this.points=points;
			
			exponentials=new Vector.<Vector.<Complex> >();
			reverseExponentials=new Vector.<Vector.<Complex> >();
			
			var sqrtPoints:Number = Math.sqrt(points);
			// calculate binary log
			
			var tempPoints:int=points-1;
			while (tempPoints != 0)	{
				tempPoints >>= 1;
				logPoints++;
			}
			
			var _2_l:int = 2;
			for (var l:uint = 1; l <= logPoints; l++)	{
				var subV:Vector.<Complex>=new Vector.<Complex>();
				var RsubV:Vector.<Complex>=new Vector.<Complex>();
	
				for (i = 0; i < points; i++ )	{
						var re:Number =  Math.cos (2. * Math.PI * i / _2_l);
						var im:Number = -Math.sin (2. * Math.PI * i / _2_l);
						RsubV.push( new Complex(re, im) );
						
						re =  Math.cos (-2. * Math.PI * i / _2_l);
						im = -Math.sin (-2. * Math.PI * i / _2_l);
						subV.push( new Complex(re, im) );
				}
				exponentials.push(subV);
				reverseExponentials.push(RsubV);
				_2_l *= 2;
			}
			
			
			// set up bit reverse mapping
			posMap=new Vector.<uint>();
			invPosMap=new Vector.<uint>()
			invPosMap.length=points;
			var rev:uint = 0;
			var halfPoints:uint = points/2;
			for (i = 0; i < points - 1; i++){
				posMap[i] = rev;
				invPosMap[rev]=i;
				var mask:uint = halfPoints;
				// add 1 backwards

				while (rev >= mask) {
					rev -= mask; // turn off this bit
					mask >>= 1;
					if(rev==0 && mask == 0) {
						throw ArgumentError("Points has to be a multiple of 2!");
					}
				}
				rev += mask;
			}
			posMap[points-1] = points-1;
		}
		
		public function loadSamples(b:ByteArray):void {
			
			values=new Vector.<Complex>();
			values.length=points;
			
			for(var i:uint;i<points;++i) {
				values[posMap[points-i-1]]=new Complex(b.readFloat(),0);
				CONFIG::DOUBLE_READ {
					b.readFloat();
				}
			}
			
		}
		
		public function unloadSamples(b:ByteArray):void {
			
			for(var i:uint=0;i<points;i++) {
				var sample:Number=values[posMap[i]].real;
				b.writeFloat(sample);
				CONFIG::DOUBLE_READ {
					b.writeFloat(sample)
				}
			}
			
		}
		
		public function FFT(points:uint) {
			buildExponentials(points);
		}
		
		public function transform():void {
			_transform(exponentials);
		}
		
		public function _transform(exponents:Vector.<Vector.<Complex> >):void {
			
			/*
				Fast fouirer transform class based on code copyright to Reliable Software 2006 (unknown license)
			*/
			
			var step:uint = 1;
			for (var level:uint = 1; level <= logPoints; level++)	{
				var increm:uint = step * 2;
				
				for (var j:uint = 0; j < step; j++) {
					// U = exp ( - 2 PI j / 2 ^ level )
					var U:Complex = exponents[level-1][j];
					
					for (var i:uint = j; i < points; i += increm)	{
						// in-place butterfly
						// Xnew[i]      = X[i] + U * X[i+step]
						// Xnew[i+step] = X[i] - U * X[i+step]
						// X'=X+ U * Y
						// Y'=X- U * Y
						var T:Complex = U.clone();
						T.mulEq(values[i+step]);
						values[i+step]=values[i].clone();
						values[i+step].subEq(T);
						values[i].addEq(T);
					}
				}
				step *= 2;
			}
		}
		
		public function reverseTransform():void {
			var i:uint;
			
			for(i=points/2;i>0;--i) {
				var t:Complex=values[i-1];
				values[i-1]=values[points/2+i-1];
				values[points/2+i-1]=t;
			}
			
			_transform(reverseExponentials);
			for(i=0;i<points;++i) {
				values[i].intDivEq(points);
			}
			
			
		}
		
		public function oldreverseTransform():void {
			
			var step:uint = 1;
			for (var level:uint = 1; level <= logPoints; level++)	{
				var increm:uint = step * 2;
				
				for (var j:uint = 0; j < step; j++) {
					// U = exp ( - 2 PI j / 2 ^ level )
					var U:Complex = exponentials[level-1][j];
					
					for (var i:uint = j; i < points; i += increm)	{
						// in-place butterfly
						// Xnew[i]      = X[i] + U * X[i+step]
						// Xnew[i+step] = X[i] - U * X[i+step]
						// X'=X+ U * Y
						// Y'=X- U * Y
						
						var newX:Complex=values[i].clone();
						newX.addEq(values[i+step]);
						newX.intDivEq(2);
						//I can now clober the real copies
						values[i+step].intDivEq(2);
						values[i].subEq(values[i+step]);
						values[i].divEq(U);
						var newY:Complex=values[i];
						
						//now, I can overwrite the old data with these fresh objects.
						values[i]=newX;
						values[i+step]=newY;
					}
				}
				step *= 2;
			}
		}
		
		public function pointToFreq(point:uint):Number {
			return 44100/points*point;
		}
		
		public function freqToPoint(freq:Number):uint {
			return points * freq / 44100;
		}
	}
}