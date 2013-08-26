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

		public function getChunkByType(type:String):Chunk {
			for each(var chunk:Chunk in subchunks) {
				var listChunk:LISTChunk=chunk as LISTChunk;
				if(listChunk) {
					if(listChunk.listType==type) return chunk;
				} else {
					if(chunk.tag==type) return chunk;
				}
			}
			return null;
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
			} else if(listType in parser.registeredLISTChunks) {
				chunkClass=parser.registeredLISTChunks[listType];
			}
			
			const chunk:LISTChunk=new chunkClass(listType);
			
			while(data.bytesAvailable>8) {
				chunk.subchunks.push(parser.parse(data));
			}
			
			chunk.postParse();
			
			return chunk;
		}
		
		protected function postParse():void {}
		
		public override function toXML():XML {
			var list:XML=<{tag} listType={listType} />;
			for each(var chunk:Chunk in subchunks) {
				if(!chunk) {
					list.appendChild(<null />);
					continue;
				}
				list.appendChild(chunk.toXML());
			}
			return list;
		}
	}
	
}
