package HTools.RIFF {
	
	import flash.utils.*;
	
	public class ZSTRChunk extends Chunk {
		
		public var value:String;

		public function ZSTRChunk(tag:String) {
			super(tag);
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeUTFBytes(value);
			b.writeByte(0);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const chunk:ZSTRChunk=new ZSTRChunk(parser.lastTag);
			chunk.value=data.readUTFBytes(data.length-1);
			data.position++;
			return chunk;
		}
		
		public override function toXML():XML {
			return <{tag}>{value}</{tag}>;
		}

	}
	
}
