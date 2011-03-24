package HTools.Audio {
	
	import flash.utils.*;
	
	public class HoldResampler implements Resampler {
		
		public var source:Function;
		public var outputRate:uint;
		public var inputRate:uint;
		
		
		private var score:int;
		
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
		}
		
		private var left:Number,right:Number;
		
		public function generate(ob:ByteArray,genLength:uint):uint {
			
			var i:uint;
			
			const readSize:uint=4000;
			
			do {
				
				for(;score<=0;score+=outputRate) {
				
					if(buff.position==buff.length) {
						buff.position=0;
						var readLen:uint=source(buff,readSize);
						buff.position=0;
						if(readLen!=readSize) return i;
					}
					
					left=buff.readFloat();
					right=buff.readFloat();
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
