package HTools.Audio {
	
	import flash.utils.*;
	
	public class HoldResampler implements Resampler {
		
		public var source:Function;
		public var outputRate:uint;
		public var inputRate:uint;
		
		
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
			buff.length=0;
			score=0;
			leftInBuff=0;
		}
		
		private var left:Number,right:Number;
		
		public function generate(ob:ByteArray,genLength:uint):uint {
			
			var i:uint;
			
			const readSize:uint=4000;
			
			do {
				
				for(;score<=0;score+=outputRate) {
				
					if(leftInBuff==0) {
						buff.position=0;
						var readLen:uint=source(buff,readSize);
						buff.position=0;
						
						leftInBuff=readLen;
						if(readLen<readSize) genLength=leftInBuff;
					}
					
					left=buff.readFloat();
					right=buff.readFloat();
					
					if(leftInBuff) {
						--leftInBuff;
					} else {
						break;
					}
				}
				
				for(;score>0 && i<genLength;score-=inputRate,++i) {
					ob.writeFloat(left);
					ob.writeFloat(right);
				}
			} while(i<genLength);
			
			return i;
		}

	}
	
}
