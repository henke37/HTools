package HTools.Input {
	import flash.utils.*;
	import flash.events.Event;
	
	public class InputReplayer extends BaseInput {
		
		private var log:ByteArray;
		private var length:uint;
		
		private static const headerLen:uint=4;
		private static const frameLen:uint=4+4+4+1;
		
		public function InputReplayer(log:ByteArray) {
			if(!log) throw new ArgumentError("Log can't be null!");
			this.log=log;
			
			log.endian=Endian.BIG_ENDIAN;
			
			length=log.readUnsignedInt();
		}
		
		public override function reset():void {
			super.reset();
			log.position=4;
		}
		
		public function get position():uint { return (log.position-headerLen)/frameLen; }
		public function set position(p:uint):void { log.position=headerLen+p*frameLen; }
		
		protected override function readNextFrame():void {
			if(log.bytesAvailable<frameLen) {
				currentKeys=0;
				dispatchEvent(new Event(Event.COMPLETE));
				return;
			}
			currentKeys=log.readUnsignedInt();
			mouseX=log.readFloat();
			mouseY=log.readFloat();
			mouseDown=log.readBoolean();
		}

	}
	
}
