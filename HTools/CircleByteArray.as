package HTools {
	
	import flash.utils.*;
	
	public class CircleByteArray extends ByteArray {
		
		private var _writePosition:uint;
		private var _readPosition:uint;

		public function CircleByteArray(l:uint) {
			// constructor code
			length=l;
		}
		
		public override function readBytes(bytes:ByteArray,offset:uint=0,l:uint=0):void {
			if(l==0) {
				l=bytes.length-offset;
			}
			
			position=_readPosition;
			
			if(l+position>length) {
				var firstBlock:uint=length-_readPosition;
				super.readBytes(bytes,offset,firstBlock);
				position=0;
				super.readBytes(bytes,offset+firstBlock,l-firstBlock);
			} else {
				super.readBytes(bytes,offset,l);
			}
			readPosition+=l;
		}
		
		public override function get length():uint {
			return super.length;
		}
		
		public override function set length(l:uint):void {
			_readPosition%=l;
			_writePosition%=l;
			super.length=l;
		}
		
		public override function writeBytes(bytes:ByteArray,offset:uint=0,l:uint=0):void {
			if(l==0) {
				l=length;
			}
			
			position=_writePosition;
			
			if(l+_writePosition>length) {
				var firstBlock:uint=length-_writePosition;
				super.writeBytes(bytes,offset,firstBlock);
				position=0;
				super.writeBytes(bytes,offset+firstBlock,l-firstBlock);
			} else {
				super.writeBytes(bytes,offset,l);
			}
			writePosition+=l;
		}
		
		public function get writePosition():uint {
			return _writePosition;
		}
		
		public function get readPosition():uint {
			return _readPosition;
		}
		
		public function set readPosition(p:uint):void {
			_readPosition=p%length;
		}
		
		public function set writePosition(p:uint):void {
			_writePosition=p%length;
		}
		
		public override function clear():void {
			_writePosition=0;
			_readPosition=0;
			super.clear();
		}
		
		public override function deflate():void {
			writePosition=position;
			super.deflate();
		}
		
		public override function inflate():void {
			writePosition=position;
			super.inflate();
		}
		
		public override function readBoolean():Boolean {
			position=_readPosition;
			readPosition+=1;
			return super.readBoolean();
		}
		
		public override function readByte():int {
			position=_readPosition;
			readPosition+=1;
			return super.readByte();
		}
		
		public override function readDouble():Number {
			position=_readPosition;
			readPosition+=8;
			return super.readDouble();
		}
		
		public override function readFloat():Number {
			position=_readPosition;
			readPosition+=4;
			return super.readFloat();
		}
		
		public override function readInt():int {
			position=_readPosition;
			readPosition+=4;
			return super.readInt();
		}
		
		public override function readShort():int {
			position=_readPosition;
			readPosition+=2;
			return super.readShort();
		}
		
		public override function readUnsignedByte():uint {
			position=_readPosition;
			readPosition+=1;
			return super.readUnsignedByte();
		}
		
		public override function readUnsignedInt():uint {
			position=_readPosition;
			readPosition+=4;
			return super.readUnsignedInt();
		}
		
		public override function readUnsignedShort():uint {
			position=_readPosition;
			readPosition+=2;
			return super.readUnsignedShort();
		}
		
		public override function writeBoolean(x:Boolean):void {
			position=_writePosition;
			writePosition+=1;
			super.writeBoolean(x);
		}
		
		public override function writeDouble(x:Number):void {
			position=_writePosition;
			writePosition+=8;
			super.writeDouble(x);
		}
		
		public override function writeFloat(x:Number):void {
			position=_writePosition;
			writePosition+=4;
			super.writeFloat(x);
		}
		
		public override function writeInt(x:int):void {
			position=_writePosition;
			writePosition+=4;
			super.writeInt(x);
		}
		
		public override function writeShort(x:int):void {
			position=_writePosition;
			writePosition+=2;
			super.writeShort(x);
		}
		
		public override function writeUnsignedInt(x:uint):void {
			position=_writePosition;
			writePosition+=4;
			super.writeUnsignedInt(x);
		}
		
	}
	
}
