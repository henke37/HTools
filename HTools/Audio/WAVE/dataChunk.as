package HTools.Audio.WAVE {
	
	import HTools.RIFF.*;
	
	import flash.utils.*;
	
	public class dataChunk extends Chunk {

		public function dataChunk() {
			super("data");
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			return new dataChunk();
		}

	}
	
}
