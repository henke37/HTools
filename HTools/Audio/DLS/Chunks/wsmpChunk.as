package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class wsmpChunk extends Chunk {
		
		public var unityNote:uint=60;
		public var fineTune:int=0;
		public var attuneation:int;
		public var flags:uint;
		
		public static const F_WSMP_NO_TRUNCATION:uint=0x0001;
		public static const F_WSMP_NO_COMPRESSION:uint=0x0002;
		
		public var loopType:uint=0;
		public var loopStart:uint;
		public var loopLength:uint;
		
		public static const headerLen:uint=4+2+2+4+4+4;
		
		public static const WLOOP_TYPE_FORWARD:uint=1;

		public function wsmpChunk(unityNote:uint,loopStart:uint=0,loopLength:uint=0) {
			super("wsmp");
			
			this.unityNote=unityNote;
			
			if(loopLength>0) {
				this.loopType=WLOOP_TYPE_FORWARD
				this.loopStart=loopStart;
				this.loopLength=loopLength;
			}
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeUnsignedInt(headerLen);
			b.writeShort(unityNote);
			b.writeShort(fineTune);
			b.writeInt(attuneation);
			b.writeUnsignedInt(flags);
			b.writeUnsignedInt(loopType);//really the count of loopdata entries, but that is always zero or one
			
			if(loopType==1) {
				b.writeUnsignedInt(4*4);
				b.writeUnsignedInt(loopType);
				b.writeUnsignedInt(loopStart);
				b.writeUnsignedInt(loopLength);
			}
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			const readHeaderLen:uint=data.readUnsignedInt();
			const unity:uint=data.readUnsignedShort();
			const fine:uint=data.readShort();
			const att:uint=data.readInt();
			const flags:uint=data.readUnsignedInt();
			const loopCount:uint=data.readUnsignedInt();
			
			if(loopCount==1) {
				var loopHdrSize:uint=data.readUnsignedInt();
				var loopType:uint=data.readUnsignedInt();
				var loopStart:uint=data.readUnsignedInt();
				var loopLen:uint=data.readUnsignedInt();
			}
			
			const chunk:wsmpChunk=new wsmpChunk(unity,loopStart,loopLen);
			chunk.attuneation=att;
			chunk.flags=flags;
			chunk.fineTune=fine;
			
			return chunk;
		}
		
		public override function toXML():XML {
			var node:XML=<wsmp unityNote={unityNote} fineTune={fineTune} attuneation={attuneation} flags={flags} />;
			if(loopType) {
				node.appendChild(<loop start={loopStart} len={loopLength} />);
			}
			return node;
		}

	}
	
}
