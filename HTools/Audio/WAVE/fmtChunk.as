package HTools.Audio.WAVE {
	
	import HTools.RIFF.*;
	import flash.utils.ByteArray;
	
	public class fmtChunk extends Chunk {

		public function fmtChunk() {
			super("fmt ");
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			return new fmtChunk();
		}

	}
	
}
