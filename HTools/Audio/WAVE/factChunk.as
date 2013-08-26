package HTools.Audio.WAVE {
	import HTools.RIFF.*;
	import flash.utils.*;
	
	public class factChunk extends Chunk {
		
		public var sampleLength:uint;

		public function factChunk(sampleLen:uint) {
			super("fact");
			sampleLength=sampleLen;
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const sampleLen:uint=data.readUnsignedInt();
			return new factChunk(sampleLen);
		}

		public override function toXML():XML {
			return <fact sampleLength={sampleLength} />;
		}
	}
	
}
