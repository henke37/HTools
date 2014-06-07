package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	import HTools.Audio.DLS.Chunks.*;
	
	public class Oscillator {
		
		private var voice:Voice;
		
		private var sample:Sample;
		private var region:InstrumentRegion;
		
		/** The progress thrught the sample
		Measured as zero to the number of samples */
		private var samplePos:Number;
		
		private static const BYTES_PER_STEREO_SAMPLE:uint=4*2;
		private static const BYTES_PER_MONO_SAMPLE:uint=4;
		
		private static const OUTPUT_RATE:Number=44100;

		public function Oscillator(voice:Voice) {
			this.voice=voice;
		}
		
		public function reset():void {
			
		}
		
		public function prepareNote(region:InstrumentRegion):void {
			this.region=region;
			this.sample=region.sample;
			
			sample.loadSampleData();
			
			samplePos=0;
		}
		
		public function renderSamples(wantedSamples:uint,out:ByteArray,pitch:ByteArray,attenuation:ByteArray):void {
			if(sample.fmt.channels==2) {
				renderSamplesStereo(wantedSamples,out,pitch,attenuation);
			} else {
				renderSamplesMono(wantedSamples,out,pitch,attenuation);
			}
		}
		
		private function renderSamplesStereo(wantedSamples:uint,out:ByteArray,pitchData:ByteArray,attenuationData:ByteArray):void {
			const sampleData:ByteArray=sample.sampleData;
			
			for(var i:uint=0;i<wantedSamples;++i) {
				//the position into an individual sample
				var sampleProgress:Number=samplePos-Math.floor(samplePos);
				
				var pitch:Number=pitchData.readFloat();
				var attenuation:Number=attenuationData.readFloat();
				
				sampleData.position=uint(samplePos)*BYTES_PER_STEREO_SAMPLE;
				
				var leftPrev:Number=sampleData.readFloat();
				var rightPrev:Number=sampleData.readFloat();
				
				//ensure wraparound in the case that we are going from one end to the other
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				var leftFuture:Number=sampleData.readFloat();
				var rightFuture:Number=sampleData.readFloat();
				
				var left:Number=leftPrev*(1-sampleProgress)+leftFuture*sampleProgress;
				var right:Number=rightPrev*(1-sampleProgress)+rightFuture*sampleProgress;
				
				
				left*=attenuation;
				right*=attenuation;
				
				out.writeFloat(left);
				out.writeFloat(right);
				
				var progressRate:Number=OUTPUT_RATE/pitch;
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
		
		private function renderSamplesMono(wantedSamples:uint,out:ByteArray,pitchData:ByteArray,attenuationData:ByteArray):void {
			const sampleData:ByteArray=sample.sampleData;
			
			//TODO: figure out these ones too
			const sampleAttenuation:Number=region.wsmp.attuneation;
			const samplePitch:Number=region.wsmp.fineTune;
			
			for(var i:uint=0;i<wantedSamples;++i) {
				//the position into an individual sample
				var sampleProgress:Number=samplePos-Math.floor(samplePos);
				
				var pitch:Number=pitchData.readFloat()*samplePitch;
				var attenuation:Number=attenuationData.readFloat()*sampleAttenuation;
				
				sampleData.position=uint(samplePos)*BYTES_PER_MONO_SAMPLE;
				
				//if(sampleData.bytesAvailable==0) { sampleData.position=0; }		
				var leftPrev:Number=sampleData.readFloat();
				
				//ensure wraparound in the case that we are going from one end to the other
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				var leftFuture:Number=sampleData.readFloat();
				
				var left:Number=leftPrev*(1-sampleProgress)+leftFuture*sampleProgress;
				
				left*=attenuation;
				
				out.writeFloat(left);
				out.writeFloat(left);
				
				var progressRate:Number=OUTPUT_RATE/pitch;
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
