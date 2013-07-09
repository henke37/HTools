package HTools {
	
	import flash.utils.*;
	
	public function writeVarLen(data:ByteArray,value:uint):void {
		
		for(;;) {
			var hasMore:Boolean=value > 127;
			
			var outVal:uint=value & 127;
			outVal+= hasMore ? 128 : 0;
			data.writeByte(outVal);
			
			if(!hasMore) return;
			
			value=value >>> 7;
		}
	}
}