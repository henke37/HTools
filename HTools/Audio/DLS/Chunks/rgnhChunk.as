package HTools.Audio.DLS.Chunks {
	
	import flash.utils.*;
	import HTools.RIFF.*;
	
	public class rgnhChunk extends Chunk {
		
		public var lowKey:uint;
		public var highKey:uint;
		
		public var lowVel:uint=0;
		public var highVel:uint=127;
		
		public var flags:uint;
		
		public var keyGroup:uint;
		
		public static const F_RGN_OPTION_SELFNONEXCLUSIVE:uint=1;

		public function rgnhChunk(lowKey:uint,highKey:uint,flags:uint=0,keyGroup:uint=0) {
			super("rgnh");
			if(lowKey>highKey) throw new RangeError("Low key can't be higher than high key!");
			this.lowKey=lowKey;
			this.highKey=highKey;
			
			this.flags=flags;
			
			this.keyGroup=keyGroup;
		}
		
		protected override function writeContents(b:ByteArray):void {
			b.writeShort(lowKey);
			b.writeShort(highKey);
			
			//velocity range, always everything in DLS1
			b.writeShort(lowVel);
			b.writeShort(highVel);
			
			b.writeShort(flags);
			b.writeShort(keyGroup);
		}
		
		public static function parseChunk(data:ByteArray,parser:ChunkParser):Chunk {
			var lowKey:uint=data.readUnsignedShort();
			var highKey:uint=data.readUnsignedShort();
			
			var lowVel:uint=data.readUnsignedShort();
			var highVel:uint=data.readUnsignedShort();
			
			var flags:uint=data.readUnsignedShort();
			var keyGroup:uint=data.readUnsignedShort();
			
			var chunk:rgnhChunk=new rgnhChunk(lowKey,highKey,flags,keyGroup);
			
			chunk.lowVel=lowVel;
			chunk.highVel=highVel;
			
			return chunk;
		}
		
		public override function toXML():XML {
			return <rgnh lowKey={lowKey} highKey={highKey} lowVel={lowVel} highVel={highVel} flags={flags} keyGroup={keyGroup} />;
		}

	}
	
}
