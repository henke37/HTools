package HTools {
	
	import flash.utils.*;
	
	public class WaveWriter {
		
		
		public var outBuffer:ByteArray;
		
		private const stereo:Boolean=true;
		private const sampleRate:uint=44100;
		private var bitsPerSample:uint=8;
		
		private var writePointer:uint;
		
		private var riffSizePointer:uint, dataSizePointer:uint;
		
		public function WaveWriter(b:ByteArray=null) {
			
			if(b) {
				outBuffer=b;
			} else {
				outBuffer=new ByteArray();
			}
			
			writeWAVEHeader();
			
		}
		
		private function writeWAVEHeader():void {
			outBuffer.endian=Endian.BIG_ENDIAN;
			
			outBuffer.writeUnsignedInt(0x52494646);//riff marker
			
			riffSizePointer=outBuffer.position;
			outBuffer.writeUnsignedInt(0);//Size, to be filled in later
			
			outBuffer.writeUnsignedInt(0x57415645);//wave marker
			
			//write the fmt  chunk now
			
			outBuffer.writeUnsignedInt(0x666D7420);//fmt marker
			
			outBuffer.endian=Endian.LITTLE_ENDIAN;
			
			outBuffer.writeUnsignedInt(16);//length of the chunk
			outBuffer.writeShort(1);//commpression, uncompressed PCM
			outBuffer.writeShort(stereo+1);//channel count
			outBuffer.writeUnsignedInt(sampleRate);//samplerate
			outBuffer.writeUnsignedInt(sampleRate*(stereo+1)*bitsPerSample/8);//ByteRate
			outBuffer.writeShort((stereo+1)*bitsPerSample/8);//Block align
			outBuffer.writeShort(bitsPerSample);//bits per sample
			
			//write the data chunk now
			outBuffer.endian=Endian.BIG_ENDIAN;
			outBuffer.writeUnsignedInt(0x64617461);//data marker
			outBuffer.endian=Endian.LITTLE_ENDIAN;
			
			dataSizePointer=outBuffer.position;
			outBuffer.writeUnsignedInt(0);//Size, to be filled in later
			
			writePointer=outBuffer.position;
			
		}
		
		public function updateSizeFields():void {
			//update length values that's not been updated during bulk writing
			
			//position difference from begining of data tag to end of data,
			// not counting the size field itself
			var sampleByteLength:uint=writePointer-(dataSizePointer+4);
			
			//riff tag size + wave tag size + fmt tag size + data tag header size + data tag body size
			var fileLength:uint=8+4+0x18+8+sampleByteLength;
			
			if(fileLength<8+4+0x18+8) {
				throw new ArgumentError("Oh shit, the file wrapped");
			}
			
			outBuffer.endian=Endian.LITTLE_ENDIAN;
			
			outBuffer.position=riffSizePointer;
			outBuffer.writeUnsignedInt(fileLength-8);//RIFF header does not count in the RIFF header
			
			outBuffer.position=dataSizePointer;
			outBuffer.writeUnsignedInt(sampleByteLength);
			
		}
		
		public function addSamples(sb:ByteArray) {
			outBuffer.position=writePointer;
			outBuffer.endian=Endian.LITTLE_ENDIAN;
			
			while(sb.position<sb.length) {
				var left:Number=sb.readFloat();
				var right:Number=sb.readFloat();
				
				if(bitsPerSample==8) {
					//scale to unsigned byte
					outBuffer.writeByte(left*128+127);
					outBuffer.writeByte(right*128+127);
				} else {//assume signed 16 bit
					outBuffer.writeShort((left*(2<<16-1)) & 0xFFFF);
					outBuffer.writeShort((right*(2<<16-1)) & 0xFFFF);
				}
			}
			writePointer=outBuffer.position;
		}
	}
}
			