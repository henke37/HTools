package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	public class EnvelopeGenerator {
		
		private var voice:Voice;
		
		private static const ATTACK:uint=1;
		private static const DECAY:uint=2;
		private static const SUSTAIN:uint=3;
		private static const RELEASE:uint=4;
		
		public var attackTime:Number;
		public var decayTime:Number;
		public var sustainLevel:Number;
		public var releaseTime:Number;
		
		private var mode:uint;

		public function EnvelopeGenerator(voice:Voice) {
			this.voice=voice;
		}
		
		public function noteOff():void {
			mode=RELEASE;
		}
		
		public function reset():void {
			
		}

		public function init():void {
			mode=ATTACK;
		}
		
		public function generateSamples(out:ByteArray,wantedSamples:uint):void {}
	}
	
}
