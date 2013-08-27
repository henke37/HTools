package HTools.Audio.MidiPlayer {
	
	import HTools.Audio.Midi.*;
	import HTools.Audio.Midi.Events.*;
	import HTools.Audio.DLS.DLSArchive;
	
	public class Player {
		
		private var channels:Vector.<MidiChannel>;
		
		internal var voiceMan:VoiceManager;
		
		private var events:Vector.<MidiEvent>;

		public function Player() {
			voiceMan=new VoiceManager();
			channels=new Vector.<MidiChannel>(16,true);
			
		}
		
		public function loadDLS(archive:DLSArchive):void {
			var instrumentLoader:InstrumentLoader=new InstrumentLoader();
			instrumentLoader.loadFromDLS(archive);
		}
		
		private function executeEvents():void {
			var wantedTime:uint;
			var consumedTime:uint=0;
			for(;;) {
				if(events.length==0) {
					requestMoreEvents();
				}
				var event:MidiEvent=events[0];
				consumedTime+=ticksToTime(event.deltaTime);
				if(consumedTime>wantedTime) {
					break;
				}
				
				dispatchEvent(event);
				if(event is EndOfTrackEvent) {
					break;
				}
			};
		}
		
		private function requestMoreEvents():void {
			
		}
		
		private function ticksToTime(ticks:uint):uint {
			return ticks;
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
