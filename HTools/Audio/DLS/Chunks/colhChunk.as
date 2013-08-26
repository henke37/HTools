package HTools.Audio.DLS.Chunks {

	import flash.utils.*;
	import HTools.RIFF.*;

	public class colhChunk extends Chunk {

		public var instrumentCount:uint;

		public function colhChunk(instrumentCount:uint) {
			super("colh");
			this.instrumentCount=instrumentCount;
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(instrumentCount);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const count=data.readUnsignedInt();
			const chunk:colhChunk=new colhChunk(count);
			return chunk;
		}
		
		public override function toXML():XML {
			return <colh instrumentCount={instrumentCount} />;
		}

	}
	
}
