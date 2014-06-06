package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	public class LowFrequencyOscillator {
		
		private var voice:Voice;
		
		public var frequency:Number;
		public var startDelay:Number;
		
		private var delayCounter:uint;

		public function LowFrequencyOscillator(voice:Voice) {
			this.voice=voice;
		}
		
		public function reset():void {
			
		}
		
		public function init():void {
			
		}
		
		public function generateSamples(out:ByteArray,wantedSamples:uint):void {}

	}
	
}
