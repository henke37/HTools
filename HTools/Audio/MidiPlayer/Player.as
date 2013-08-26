package HTools.Audio.MidiPlayer {
	
	import HTools.Audio.Midi.*;
	import HTools.Audio.Midi.Events.*;
	import HTools.Audio.DLS.DLSArchive;
	
	public class Player {
		
		private var channels:Vector.<MidiChannel>;
		
		internal var voiceMan:VoiceManager;

		public function Player() {
			voiceMan=new VoiceManager();
			channels=new Vector.<MidiChannel>(16,true);
			
		}
		
		public function loadDLS(archive:DLSArchive):void {
			var instrumentLoader:InstrumentLoader=new InstrumentLoader();
			instrumentLoader.loadFromDLS(archive);
		}
		
		private function dispatchEvent(evt:MidiEvent):void {
			var channel:MidiChannel;
			if(evt.channel==0xFF) {
				for each(channel in channels) {
					channel.dispatchEvent(evt);
				}
			} else {
				channel=channels[evt.channel];
				channel.dispatchEvent(evt);
			}
		}

	}
	
}
