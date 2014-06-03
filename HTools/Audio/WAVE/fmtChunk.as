package HTools.Audio.WAVE {
	
	import HTools.RIFF.*;
	import flash.utils.ByteArray;
	
	public class fmtChunk extends Chunk {
		
		public static const WAVE_FORMAT_UNKNOWN:uint    = 0x0000;
		public static const WAVE_FORMAT_PCM:uint        = 0x0001;
		public static const WAVE_FORMAT_ADPCM:uint      = 0x0002;
		public static const WAVE_FORMAT_IEEE_FLOAT:uint = 0x0003;
		public static const WAVE_FORMAT_ALAW:uint       = 0x0006;
		public static const WAVE_FORMAT_MULAW:uint      = 0x0007;
		public static const WAVE_FORMAT_IMA_ADPCM:uint  = 0x0011;
		public static const WAVE_FORMAT_MPEG:uint       = 0x0080;
		
		public var format:uint;
		public var channels:uint;
		public var sampleRate:uint;
		public var byteRate:uint;
		public var blockAlign:uint;
		public var bitsPerSample:uint;

		public function fmtChunk() {
			super("fmt ");
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			var chunk:fmtChunk=new fmtChunk();
			
			chunk.format=data.readUnsignedShort();
			chunk.channels=data.readUnsignedShort();
			chunk.sampleRate=data.readUnsignedInt();
			chunk.byteRate=data.readUnsignedInt();
			chunk.blockAlign=data.readUnsignedShort();
			chunk.bitsPerSample=data.readUnsignedShort();
			
			if(data.bytesAvailable) {
				var extDataLen:uint=data.readUnsignedShort();
			}
			
			return chunk;
		}
		
		public override function toXML():XML {
			return <fmt format={format} channels={channels} samplerate={sampleRate} byterate={byteRate} blockAlign={blockAlign} bitsPerSample={bitsPerSample} />;
		}
		
		public static function formatToString(format:uint):String {
			return {
				WAVE_FORMAT_UNKNOWN: "WAVE_FORMAT_UNKNOWN", WAVE_FORMAT_PCM: "WAVE_FORMAT_PCM",
				WAVE_FORMAT_ADPCM: "WAVE_FORMAT_ADPCM", WAVE_FORMAT_IEEE_FLOAT: "WAVE_FORMAT_IEEE_FLOAT",
				WAVE_FORMAT_ALAW: "WAVE_FORMAT_ALAW", WAVE_FORMAT_MULAW: "WAVE_FORMAT_MULAW",
				WAVE_FORMAT_IMA_ADPCM: "WAVE_FORMAT_IMA_ADPCM", WAVE_FORMAT_MPEG: "WAVE_FORMAT_MPEG"
			}[format];
		}

	}
	
}
