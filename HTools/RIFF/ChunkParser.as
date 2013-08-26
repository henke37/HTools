package HTools.RIFF {
	import flash.utils.*;
	
	public class ChunkParser {
		
		public var registeredChunks:Object={
			"RIFF": LISTChunk.parseChunk,
			"LIST": LISTChunk.parseChunk
		};
		
		public var registeredLISTChunks:Object= {
			"INFO": INFOChunk,
			"RIFF": RIFFChunk
		}
		
		public var lastTag:String;

		public function ChunkParser() {
			// constructor code
		}

		public function parse(data:ByteArray):Chunk {
			data.endian=Endian.LITTLE_ENDIAN;
			const tag:String=data.readUTFBytes(4);
			const len:uint=data.readUnsignedInt();
			
			const contents:ByteArray=new ByteArray();
			data.readBytes(contents,0,len);
			contents.endian=Endian.LITTLE_ENDIAN;
			
			lastTag=tag;
			
			var chunk:Chunk=null;
			
			if(tag in registeredChunks) {
				var parser:Function=registeredChunks[tag];
				chunk=parser(contents,this);
			} else {
				chunk=new BadChunk(tag);
				trace("Unknown chunk type: "+tag);
			}
			
			//padding
			if(data.position%2!=0) data.position++;
			
			return chunk;
		}
	}
	
}
