package HTools.Audio.WAVE {
	import HTools.RIFF.*;
	
	import flash.media.Sound;
	import flash.utils.*;
	
	public class WaveReader {
		
		private var waveChunk:LISTChunk;
		
		private var fmt:fmtChunk;
		private var data:ByteArray;

		public function WaveReader(waveChunk:LISTChunk) {
			if(waveChunk.listType!="wave" && waveChunk.listType!="WAVE") throw new ArgumentError("Only WAVE files are supported!");
			this.waveChunk=waveChunk;
			
			fmt=fmtChunk(waveChunk.getChunkByType("fmt "));
			if(!fmt) throw new ArgumentError("All WAVE files must have a \"fmt \" chunk!");
			
			const dataChunk:HTools.Audio.WAVE.dataChunk=HTools.Audio.WAVE.dataChunk(waveChunk.getChunkByType("data"));
			if(!dataChunk) throw new ArgumentError("All WAVE files must have a \"data\" chunk!");
			this.data=data;
		}
		
		public function loadSound():Sound {
			const snd:Sound=new Sound();
			
			if(fmt.format==fmtChunk.WAVE_FORMAT_MPEG) {
				data.position=0;
				snd.loadCompressedDataFromByteArray(data,data.length);
			} else if(fmt.format==fmtChunk.WAVE_FORMAT_PCM || 
			fmt.format==fmtChunk.WAVE_FORMAT_IEEE_FLOAT) {
				var samples:ByteArray=decodeData();
				samples.position=0;
				snd.loadPCMFromByteArray(samples,samples.length/(4*fmt.channels),"float",fmt.channels!=0,fmt.sampleRate);
			}
			
			return snd;
		}
		
		public function decodeData():ByteArray {
			if(fmt.format==fmtChunk.WAVE_FORMAT_MPEG) throw new Error("MPEG data must be decoded using the Sound class!");
			var ba:ByteArray=new ByteArray();

			
			
			return ba;
		}

	}
	
}
