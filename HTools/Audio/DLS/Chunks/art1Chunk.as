package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class art1Chunk extends Chunk {
		
		private var subHeaderSize:uint=8;
		
		public var connections:Vector.<art1ChunkConnection>;

		public function art1Chunk() {
			super("art1");
			connections=new Vector.<art1ChunkConnection>();
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(subHeaderSize);
			b.writeUnsignedInt(connections.length);
			
			for each(var connection:art1ChunkConnection in connections) {
				b.writeShort(connection.source);
				b.writeShort(connection.control);
				b.writeShort(connection.destination);
				b.writeShort(connection.transform);
				b.writeInt(connection.scale);
			}
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const chunk:art1Chunk=new art1Chunk();
			
			const readSubHeaderSize:uint=data.readUnsignedInt();
			const conCount:uint=data.readUnsignedInt();
			
			for(var i:uint=0;i<conCount;++i) {
				var src:uint=data.readUnsignedShort();
				var ctrl:uint=data.readUnsignedShort();
				var dst:uint=data.readUnsignedShort();
				var transform:uint=data.readUnsignedShort();
				var scale:int=data.readInt();
				
				var con:art1ChunkConnection=new art1ChunkConnection(src,ctrl,dst,scale,transform);
				chunk.connections.push(con);
			}
			
			return chunk;
		}
		
		public override function toXML():XML {
			var node:XML=<art1 />;
			for each(var con:art1ChunkConnection in connections) {
				node.appendChild(con.toXML());
			}
			return node;
		}

	}
	
}
