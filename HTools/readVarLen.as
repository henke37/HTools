package HTools {
	
	import flash.utils.*;
	
	public function readVarLen(data:ByteArray):uint {
		var out:uint=0;
		var readShift:uint=0;
		for(;;) {
			var read:uint=data.readUnsignedByte();
			
			out+=(read & ~(1<<7))<<readShift;
			
			var hasMore:Boolean=Boolean(read & (1<<7));
			
			if(!hasMore) {
			   break;
			}
			readShift+=7;
		}
		
		return out;
	}
}