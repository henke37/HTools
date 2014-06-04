package HTools.Audio.WAVE {
	import HTools.RIFF.*;
	
	import flash.media.Sound;
	import flash.utils.*;
	
	public class WaveReader {
		
		private var waveChunk:LISTChunk;
		
		private var fmt:fmtChunk;
		private var data:ByteArray;
		
		public var sound:Sound;
		
		public var sampleData:ByteArray;
		public var sampleCount:uint;

		public function WaveReader(waveChunk:LISTChunk) {
			if(waveChunk.listType!="wave" && waveChunk.listType!="WAVE") throw new ArgumentError("Only WAVE files are supported!");
			this.waveChunk=waveChunk;
			
			fmt=fmtChunk(waveChunk.getChunkByType("fmt "));
			if(!fmt) throw new ArgumentError("All WAVE files must have a \"fmt \" chunk!");
			
			const dataChunk:HTools.Audio.WAVE.dataChunk=HTools.Audio.WAVE.dataChunk(waveChunk.getChunkByType("data"));
			if(!dataChunk) throw new ArgumentError("All WAVE files must have a \"data\" chunk!");
			this.data=dataChunk.data;
		}
		
		public function loadSound():void {
			sound=new Sound();
			
			if(fmt.format==fmtChunk.WAVE_FORMAT_MPEG) {
				data.position=0;
				sound.loadCompressedDataFromByteArray(data,data.length);
			} else if(fmt.format==fmtChunk.WAVE_FORMAT_PCM || 
			fmt.format==fmtChunk.WAVE_FORMAT_IEEE_FLOAT) {
				decodeData();
				sampleData.position=0;
				sound.loadPCMFromByteArray(sampleData,sampleData.length/(4*fmt.channels),"float",fmt.channels!=1,fmt.sampleRate);
			} else {
				throw new Error("Unimplemented data format "+fmtChunk.formatToString(fmt.format));
			}
		}
		
		public function loadSamples():void {
			if(fmt.format==fmtChunk.WAVE_FORMAT_MPEG) {
				loadSound();
				loadMp3Samples();
			} else {
				decodeData();
			}
		}
		
		private function loadMp3Samples():void {
			sampleData=new ByteArray();
			
			const chunkLen:uint=10000;
			do {
				var samplesRead:uint=sound.extract(sampleData,chunkLen);
				sampleCount+=samplesRead;
			} while(samplesRead==chunkLen);
		}
		
		private function decodeData():void {
			if(fmt.format==fmtChunk.WAVE_FORMAT_MPEG) throw new Error("MPEG data must be decoded using the Sound class!");
			
			const data:ByteArray=this.data;
			
			data.endian=Endian.LITTLE_ENDIAN;
			
			sampleData=new ByteArray();
			
			var i:uint;
			var sampleCount:uint=data.length/(fmt.bitsPerSample/8);//no division by channel count
			var val:Number;

			if(fmt.bitsPerSample==8) {
				for(;i<sampleCount;++i) {
					val=data.readUnsignedByte();
					val/=128;
					val-=0.5;
					sampleData.writeFloat(val);
				}
			} else if(fmt.bitsPerSample==16) {
				for(;i<sampleCount;++i) {
					val=data.readShort();
					val=val/0x7FFF;
					if(val<-1 || val>1) throw new RangeError("Decoded value is out of range!");
					sampleData.writeFloat(val);
				}
			} else {
				throw new ArgumentError("PCM must be either 8bps or 16bps!");
			}
			
			this.sampleCount=sampleCount;
		}

	}
	
}
