package HTools.RIFF {
	
	import flash.utils.*;
	
	public class LISTChunk extends Chunk {
		
		public var subchunks:Vector.<Chunk>;
		
		public var listType:String;
		
		public var pointerTable:Vector.<uint>;
		
		public static const subHeaderSize:uint=4;

		public function LISTChunk(listType:String,chunkType:String="LIST") {
			super(chunkType);
			
			if(!listType || listType.length!=4) throw new ArgumentError("Invalid listType!");
			this.listType=listType;
			
			subchunks=new Vector.<Chunk>();
		}


		protected override function writeContents(b:ByteArray):void {
			b.writeUTFBytes(listType);
			
			if(pointerTable) {
				pointerTable.length=subchunks.length;
				pointerTable.fixed=true;
			}
			
			for(var i:uint=0;i<subchunks.length;++i) {
				var chunk:Chunk=subchunks[i];
				
				if(pointerTable) {
					pointerTable[i]=b.position;
				}
				b.writeBytes(chunk.writeChunk());
				
				if(listType=="DLS ") {
					if(chunk is LISTChunk) {
						trace(chunk.writeChunk().length,b.position,chunk.tag,LISTChunk(chunk).listType);
					} else {
						trace(chunk.writeChunk().length,b.position,chunk.tag);
					}
				}
			}
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			var listType:String=data.readUTFBytes(4);
			
			var chunkClass:Class=LISTChunk;
			if(parser.lastTag in parser.registeredLISTChunks) {
				chunkClass=parser.registeredLISTChunks[parser.lastTag];
			}
			
			const chunk:LISTChunk=new LISTChunk(listType);
			
			while(data.bytesAvailable>8) {
				chunk.subchunks.push(parser.parse(data));
			}
			
			return chunk;
		}
	}
	
}
