package HTools.Audio.WAVE {
	
	import HTools.RIFF.*;
	
	import flash.utils.*;
	
	public class dataChunk extends Chunk {
		
		public var data:ByteArray;

		public function dataChunk(data:ByteArray) {
			super("data");
			this.data=data;
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			return new dataChunk(data);
		}

	}
	
}
