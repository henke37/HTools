package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class versChunk extends Chunk {
		
		public var major:uint=1;
		public var minor:uint=0;
		public var revision:uint=0;
		public var build:uint=0;

		public function versChunk() {
			super("vers");
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeByte(major);
			b.writeByte(minor);
			b.writeByte(revision);
			b.writeByte(build);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const chunk=new versChunk();
			chunk.major=data.readUnsignedByte();
			chunk.minor=data.readUnsignedByte();
			chunk.revision=data.readUnsignedByte();
			chunk.build=data.readUnsignedByte();
			
			return chunk;
		}
		
		public override function toXML():XML {
			return <vers major={major} minor={minor} revision={revision} build={build} />;
		}

	}
	
}
