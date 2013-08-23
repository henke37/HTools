package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class ptblChunk extends Chunk{

		private var pointerTable:Vector.<uint>;
		
		private const subheaderSize:uint=8;

		public function ptblChunk(pointerTable:Vector.<uint>) {
			super("ptbl");
			this.pointerTable=pointerTable;
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(subheaderSize);
			b.writeUnsignedInt(pointerTable.length);
			
			for(var i:uint=0;i<pointerTable.length;++i) {
				b.writeUnsignedInt(pointerTable[i] - (Chunk.headerSize+LISTChunk.subHeaderSize) ); //
			}
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const readHeaderSize:uint=data.readUnsignedInt();
			const cueCount:uint=data.readUnsignedInt();
			
			var pointerTable:Vector.<uint>=new Vector.<uint>(cueCount,true);
			
			for(var i:uint=0;i<cueCount;++i) {
				pointerTable[i]=data.readUnsignedInt();
			}
			
			return new ptblChunk(pointerTable);
		}

	}
	
}
