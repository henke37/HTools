package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	import HTools.Audio.WAVE.*;
	import HTools.Audio.DLS.Chunks.*;
	
	import flash.media.Sound;
	import flash.utils.*;
	
	public class Sample {
		
		public var wsmp:wsmpChunk;
		
		public var fmt:fmtChunk;
		public var fact:factChunk;
		public var data:dataChunk;
		
		public var waveChunk:LISTChunk;
		
		public var sampleData:ByteArray;
		
		public var sampleCount:uint;
		public var sampleRate:Number;

		public function Sample() {
			// constructor code
		}
		
		public function loadSampleData():void {	
			if(sampleData) return;
			var waveReader:WaveReader=new WaveReader(waveChunk);
			const startTime:uint=getTimer();
			waveReader.loadSamples();
			sampleData=waveReader.sampleData;
			sampleCount=waveReader.sampleCount;
			trace("LoadSamples took",getTimer()-startTime,"ms");
		}
		
		public static function loadFromDLSChunk(waveChunk:LISTChunk):Sample {
			if(waveChunk.listType!="wave") throw new ArgumentError("Samples require \"wave\" chunks!");
			const sample:Sample=new Sample();
			sample.waveChunk=waveChunk;
			
			sample.fmt=fmtChunk(waveChunk.getChunkByType("fmt "));
			if(!sample.fmt) throw new ArgumentError("All samples must have a \"fmt \" chunk!");
			sample.fact=factChunk(waveChunk.getChunkByType("fact"));
			
			if(sample.fmt.format!=1 && !sample.fact) throw new ArgumentError("All encodings other than 1 must include a \"fact\" chunk!");
			
			sample.data=dataChunk(waveChunk.getChunkByType("data"));
			if(!sample.data) throw new ArgumentError("All samples must have a \"data\" chunk!");
			
			sample.wsmp=wsmpChunk(waveChunk.getChunkByType("wsmp"));
			
			sample.sampleRate=sample.fmt.sampleRate;
			
			return sample;
		}

	}
	
}
