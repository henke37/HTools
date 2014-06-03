package HTools.Audio.MidiPlayer {
	import flash.utils.*;
	
	public class Oscillator {
		
		private var sample:Sample;
		
		/** The progress thrught the sample
		Measured as zero to the number of samples */
		private var samplePos:Number;
		
		/** How much to add to samplePos for each generated sample */
		private var progressRate:Number;
		
		private static const BYTES_PER_SAMPLE:uint=4*2;

		public function Oscillator() {
			// constructor code
		}
		
		public function reset():void {
			
		}
		
		public function prepareNote(sample:Sample,freq:Number):void {
			this.sample=sample;
			
			sample.loadSampleData();
			
			samplePos=0;
		}
		
		public function renderSamples(wantedSamples:uint,out:ByteArray):void {
			const sampleData:ByteArray=sample.sampleData;
			
			for(var i:uint=0;i<wantedSamples;++i) {
				//the position into an individual sample
				const sampleProgress:Number=samplePos-Math.floor(samplePos);
				
				sampleData.position=uint(sampleProgress)*BYTES_PER_SAMPLE;
				
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				const leftPrev:Number=sampleData.readFloat();
				const rightPrev:Number=sampleData.readFloat();
				
				if(sampleData.bytesAvailable==0) { sampleData.position=0; }				
				const leftFuture:Number=sampleData.readFloat();
				const rightFuture:Number=sampleData.readFloat();
				
				const left:Number=leftPrev*(1-sampleProgress)+leftFuture*sampleProgress;
				const right:Number=rightPrev*(1-sampleProgress)+rightFuture*sampleProgress;
				
				out.writeFloat(left);
				out.writeFloat(right);
				
				samplePos+=progressRate;
			}
		}

	}
	
}
