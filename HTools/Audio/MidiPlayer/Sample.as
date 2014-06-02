package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	import HTools.Audio.WAVE.*;
	import HTools.Audio.DLS.Chunks.*;
	
	public class Sample {
		
		public var wsmp:wsmpChunk;

		public function Sample() {
			// constructor code
		}
		
		public static function loadFromDLSChunk(waveChunk:LISTChunk):Sample {
			if(waveChunk.listType!="wave") throw new ArgumentError("Samples require \"wave\" chunks!");
			const sample:Sample=new Sample();
			
			const fmt:fmtChunk=fmtChunk(waveChunk.getChunkByType("fmt "));
			if(!fmt) throw new ArgumentError("All samples must have a \"fmt \" chunk!");
			
			sample.wsmp=wsmpChunk(waveChunk.getChunkByType("wsmp"));
			
			return sample;
		}

	}
	
}
