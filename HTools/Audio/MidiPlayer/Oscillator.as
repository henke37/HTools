package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	import HTools.Audio.DLS.Chunks.*;
	
	public class Oscillator {
		
		private var voice:Voice;
		
		private var sample:Sample;
		
		/** The progress thrught the sample
		Measured as zero to the number of samples */
		private var samplePos:Number;
		
		/** How much to add to samplePos for each generated sample */
		private var progressRate:Number;
		
		private static const BYTES_PER_STEREO_SAMPLE:uint=4*2;
		private static const BYTES_PER_MONO_SAMPLE:uint=4;
		
		private static const OUTPUT_RATE:Number=44100;

		public function Oscillator(voice:Voice) {
			this.voice=voice;
		}
		
		public function reset():void {
			
		}
		
		public function prepareNote(sample:Sample):void {
			this.sample=sample;
			
			sample.loadSampleData();
			
			samplePos=0;
		}
		
		public function set freq(f:Number):void {
			progressRate=OUTPUT_RATE/f;
		}
		
		public function renderSamples(wantedSamples:uint,out:ByteArray):void {
			if(sample.fmt.channels==2) {
				renderSamplesStereo(wantedSamples,out);
			} else {
				renderSamplesMono(wantedSamples,out);
			}
		}
		
		private function renderSamplesStereo(wantedSamples:uint,out:ByteArray):void {
			const sampleData:ByteArray=sample.sampleData;
			
			for(var i:uint=0;i<wantedSamples;++i) {
				//the position into an individual sample
				const sampleProgress:Number=samplePos-Math.floor(samplePos);
				
				sampleData.position=uint(samplePos)*BYTES_PER_STEREO_SAMPLE;
				
				var leftPrev:Number=sampleData.readFloat();
				var rightPrev:Number=sampleData.readFloat();
				
				//ensure wraparound in the case that we are going from one end to the other
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				var leftFuture:Number=sampleData.readFloat();
				var rightFuture:Number=sampleData.readFloat();
				
				var left:Number=leftPrev*(1-sampleProgress)+leftFuture*sampleProgress;
				var right:Number=rightPrev*(1-sampleProgress)+rightFuture*sampleProgress;
				
				out.writeFloat(left);
				out.writeFloat(right);
				
				samplePos+=progressRate;
				if(sample.wsmp.loopType==wsmpChunk.WLOOP_TYPE_FORWARD) {
					if(samplePos>=sample.wsmp.loopLength+sample.wsmp.loopStart) {
						samplePos-=sample.wsmp.loopLength;
					}
				} else if(samplePos>=sample.sampleCount) {
					voice.active=false;
					samplePos=sample.sampleCount;
				}
			}
		}
		
		private function renderSamplesMono(wantedSamples:uint,out:ByteArray):void {
			const sampleData:ByteArray=sample.sampleData;
			
			for(var i:uint=0;i<wantedSamples;++i) {
				//the position into an individual sample
				const sampleProgress:Number=samplePos-Math.floor(samplePos);
				
				sampleData.position=uint(samplePos)*BYTES_PER_MONO_SAMPLE;
				
				//if(sampleData.bytesAvailable==0) { sampleData.position=0; }		
				var leftPrev:Number=sampleData.readFloat();
				
				//ensure wraparound in the case that we are going from one end to the other
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				var leftFuture:Number=sampleData.readFloat();
				
				var left:Number=leftPrev*(1-sampleProgress)+leftFuture*sampleProgress;
				
				out.writeFloat(left);
				out.writeFloat(left);
				
				samplePos+=progressRate;
				if(sample.wsmp.loopType==wsmpChunk.WLOOP_TYPE_FORWARD) {
					if(samplePos>=sample.wsmp.loopLength+sample.wsmp.loopStart) {
						samplePos-=sample.wsmp.loopLength;
					}
				} else if(samplePos>=sample.sampleCount) {
					voice.active=false;
					samplePos=sample.sampleCount;
				}
			}
		}

	}
	
}
