package HTools.Audio {
	
	import flash.utils.*;
	
	/** Resamples audio by either duplicating samples or by skiping samples. */
	public class HoldResampler implements Resampler {
		
		/** The callback used to read samples from the input.*/
		public var source:Function;
		
		private var _outputRate:uint;
		private var _inputRate:uint;
		
		
		private var score:int;
		
		private var leftInBuff:uint;
		
		private var buff:ByteArray;

		public function HoldResampler(inRate:uint,outRate:uint,source:Function) {
			outputRate=outRate;
			inputRate=inRate;
			this.source=source;
			
			buff=new ByteArray();
			
			reset();
		}
		
		public function reset():void {
			left=0;
			right=0;
			buff.length=0;
			score=0;
			leftInBuff=0;
		}
		
		public function set inputRate(r:uint):void { _inputRate=r; }
		public function get inputRate():uint { return _inputRate; }
		
		public function set outputRate(r:uint):void { _outputRate=r; }
		public function get outputRate():uint { return _outputRate; }
		
		private function get ratio():Number { return _outputRate/_inputRate; }
		
		private var left:Number,right:Number;
		
		public function generate(ob:ByteArray,samples:uint):uint {
			
			var i:uint;
			
			const readSize:uint=4000;
			
			var genLength:uint=samples;
			
			outer: do {
				
				for(;score<=0;score+=outputRate) {
				
					if(leftInBuff==0) {
						buff.position=0;
						var readLen:uint=source(buff,readSize);
						buff.position=0;
						
						if(readLen==0) {
							leftInBuff=0;
							genLength=0
							break outer;
						}
						
						leftInBuff=readLen;
						if(readLen<readSize) {
							genLength=leftInBuff*ratio+i;
							if(genLength>samples) genLength=samples;
						}
					}
					
					left=buff.readFloat();
					right=buff.readFloat();
					
					if(leftInBuff) {
						--leftInBuff;
					}
				}
				
				for(;score>0 && i<genLength;score-=inputRate,++i) {
					ob.writeFloat(left);
					ob.writeFloat(right);
				}
			} while(i<genLength);
			
			if(i>samples) throw new Error("Generated too many samples!");
			
			return i;
		}

	}
	
}
