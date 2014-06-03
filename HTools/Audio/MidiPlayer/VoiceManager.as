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
		
		internal function renderSamples(wantedSamples:uint,out:ByteArray):void {
			for(var voiceIndex:uint=0;voiceIndex<voices.length;++voiceIndex) {
				var voice:Voice=voices[voiceIndex];
				if(voice.free) continue;
				voice.renderSamples(wantedSamples,out);
				
				if(voice.free) {
					freeVoices.push(voice);
				}
			}
		}

	}
	
}
