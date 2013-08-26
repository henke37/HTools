package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class inshChunk extends Chunk {
		
		public var bankId:uint;
		public var instrumentId:uint;
		
		public var regionCount:uint;
		
		public var drumkit:Boolean;
		
		private static const F_INSTRUMENT_DRUMS:uint=0x80000000;

		public function inshChunk(bankId:uint,instrumentId:uint,regionCount:uint,drumkit:Boolean=false) {
			super("insh");
			this.bankId=bankId;
			this.instrumentId=instrumentId;
			
			this.regionCount=regionCount;
			
			this.drumkit=drumkit;
		}

		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(regionCount);
			b.writeUnsignedInt(bankId | (drumkit?F_INSTRUMENT_DRUMS:0) );
			b.writeUnsignedInt(instrumentId);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const regions:uint=data.readUnsignedInt();
			var banks:uint=data.readUnsignedInt();
			const drumkit:Boolean=Boolean(banks & F_INSTRUMENT_DRUMS);
			banks &= ~F_INSTRUMENT_DRUMS;
			const instId:uint=data.readUnsignedInt();
			
			return new inshChunk(banks,instId,regions,drumkit);
		}
		
		public override function toXML():XML {
			return <insh bank={bankId} instrument={instrumentId} drumkit={drumkit?"true":"false"} />
		}
	}
	
}
