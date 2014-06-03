package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class inshChunk extends Chunk {
		
		public var bankHigh:uint;
		public var bankLow:uint;
		public var instrumentId:uint;
		
		public var regionCount:uint;
		
		public var drumkit:Boolean;
		
		private static const F_INSTRUMENT_DRUMS:uint=0x80000000;

		public function inshChunk(bankHigh:uint,bankLow:uint,instrumentId:uint,regionCount:uint,drumkit:Boolean=false) {
			super("insh");
			this.bankHigh=bankHigh;
			this.bankLow=bankLow;
			this.instrumentId=instrumentId;
			
			this.regionCount=regionCount;
			
			this.drumkit=drumkit;
		}

		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(regionCount);
			const bankBits:uint=bankHigh<<8 | bankLow;
			b.writeUnsignedInt(bankBits | (drumkit?F_INSTRUMENT_DRUMS:0) );
			b.writeUnsignedInt(instrumentId);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const regions:uint=data.readUnsignedInt();
			const bankBits:uint=data.readUnsignedInt();
			const drumkit:Boolean=Boolean(bankBits & F_INSTRUMENT_DRUMS);
			const bankLow:uint=bankBits & 0x7F;
			const bankHigh:uint=(bankBits >> 8) & 0x7F;
			const instId:uint=data.readUnsignedInt();
			
			return new inshChunk(bankHigh,bankLow,instId,regions,drumkit);
		}
		
		public override function toXML():XML {
			return <insh bankHigh={bankHigh} bankLow={bankLow} instrument={instrumentId} drumkit={drumkit?"true":"false"} />
		}
	}
	
}
