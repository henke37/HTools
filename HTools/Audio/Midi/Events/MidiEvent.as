package HTools.Audio.Midi.Events {
	
	public class MidiEvent {
		
		public var channel:uint;
		public var tick:uint;

		public function MidiEvent(channel:uint) {
			this.channel=channel;
		}

	}
	
}
