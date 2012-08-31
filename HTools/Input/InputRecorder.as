package HTools.Input {
	import flash.utils.*;
	
	public class InputRecorder extends BaseInput {
		
		private var base:BaseInput;
		
		private var log:ByteArray;

		public function InputRecorder(base:BaseInput) {
			if(!base) throw new ArgumentError("Base can't be null!");
			this.base=base;
			
			log=new ByteArray();
			log.endian=Endian.BIG_ENDIAN;
		}
		
		protected override function readNextFrame():void {
			base.nextFrame();
			
			currentKeys=base.currentKeys;
			mouseDown=base.mouseDown;
			mouseX=base.mouseX;
			mouseY=base.mouseY;
			
			log.writeUnsignedInt(currentKeys);
			log.writeFloat(mouseX);
			log.writeFloat(mouseY);
			log.writeBoolean(mouseDown);
		}
		
		public function get logLength():uint { return log.length/4; }
		
		private function writeLog(o:ByteArray):void {
			o.writeBytes(log);
		}
		
		public override function reset():void {
			super.reset();
			clearLog();
		}
		
		public function clearLog():void { log.length=0; }
		
		public function saveLog():ByteArray {
			var o:ByteArray=new ByteArray();
			o.endian=Endian.BIG_ENDIAN;
			
			o.writeUnsignedInt(logLength);
			writeLog(o);
			
			return o;
		}

	}
	
}
