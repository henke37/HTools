package HTools.Audio.MidiPlayer {
	import flash.utils.ByteArray;
	
	public class VoiceManager {
		private var voices:Vector.<Voice>;
		private var freeVoices:Vector.<Voice>;

		public function VoiceManager() {
			voices=new Vector.<Voice>();
			freeVoices=new Vector.<Voice>();
		}
		
		public function getVoice():Voice {
			if(freeVoices.length==0) {
				var v:Voice=new Voice();
				voices.push(v);
				return v;
			} else {
				return freeVoices.pop();
			}
		}
		
		public function reset():void {
			for(var voiceIndex:uint=0;voiceIndex<voices.length;++voiceIndex) {
				var voice:Voice=voices[voiceIndex];
				voice.reset();
			}
		}
		
		internal function renderSamples(wantedSamples:uint,retBuff:ByteArray):void {
			const genBuff:ByteArray=new ByteArray();
			const mixBuff:ByteArray=new ByteArray();
			const mixBuffStart:uint=0;
			const loopEnd:uint=wantedSamples*2;
			
			clearBuff(mixBuff,loopEnd);
			
			for(var voiceIndex:uint=0;voiceIndex<voices.length;++voiceIndex) {
				var voice:Voice=voices[voiceIndex];
				if(voice.free) continue;
				voice.renderSamples(wantedSamples,genBuff);
				
				mixBuff.position=mixBuffStart;
				genBuff.position=0;
				for(var i:uint=0;i<loopEnd;++i) {
					var val:Number=mixBuff.readFloat();
					var val2:Number=genBuff.readFloat();
					val+=val2;
					mixBuff.position-=4;
					mixBuff.writeFloat(val);
				}
				
				if(voice.free) {
					addFreeVoice(voice);
				}
			}
			retBuff.writeBytes(mixBuff);
		}
		
		private function addFreeVoice(voice:Voice):void {
			voice.reset();
			freeVoices.push(voice);
		}
		
		private static function clearBuff(buff:ByteArray,len:uint):void {
			for(var i:uint=0;i<len;++i) {
				buff.writeFloat(0);
			}
		}

	}
	
}
