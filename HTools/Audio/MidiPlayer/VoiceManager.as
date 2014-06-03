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
		
		internal function renderSamples(wantedSamples:uint,mixBuff:ByteArray):void {
			const genBuff:ByteArray=new ByteArray();
			
			const loopEnd:uint=wantedSamples*2;
			
			for(var voiceIndex:uint=0;voiceIndex<voices.length;++voiceIndex) {
				var voice:Voice=voices[voiceIndex];
				if(voice.free) continue;
				voice.renderSamples(wantedSamples,genBuff);
				
				mixBuff.position=0;
				genBuff.position=0;
				for(var i:uint=0;i<loopEnd;++i) {
					var val:Number=mixBuff.readFloat();
					var val2:Number=genBuff.readFloat();
					mixBuff.position-=4;
					mixBuff.writeFloat(val+val2);
				}
				
				if(voice.free) {
					freeVoices.push(voice);
				}
			}
		}

	}
	
}
