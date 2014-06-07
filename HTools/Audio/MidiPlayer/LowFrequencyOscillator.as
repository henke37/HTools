package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	public class LowFrequencyOscillator {
		
		private var voice:Voice;
		
		private var initialDelay:uint;
		private var phaseStep:Number;
		
		private var delayCounter:uint;
		private var phase:Number;
		
		private static const SAMPLE_RATE:uint=44100;

		public function LowFrequencyOscillator(voice:Voice) {
			this.voice=voice;
		}
		
		public function reset():void {
			
		}
		
		public function init():void {
			phase=0;
			delayCounter=initialDelay;
		}
		
		public function set frequency(f:Number):void {
			phaseStep=f/SAMPLE_RATE;
		}
		public function set startDelay(d:Number):void {
			initialDelay=d/SAMPLE_RATE;
		}
		
		public function generateSamples(out:ByteArray,wantedSamples:uint):void {
		
			if(delayCounter) {
				do {
					out.writeFloat(0);
					delayCounter--;
					wantedSamples--;
				} while(wantedSamples>0 && delayCounter>0);
			}
			
			do {
				var v:Number=Math.sin(phase);
				phase+=phaseStep;
				wantedSamples--;
			} while(wantedSamples>0);
		}

	}
	
}
