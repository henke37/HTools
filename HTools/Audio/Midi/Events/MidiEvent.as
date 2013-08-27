package HTools.Audio.Midi.Events {
	
	public class MidiEvent {
		
		public var channel:uint;
		public var deltaTime:uint;

		public function MidiEvent(channel:uint) {
			this.channel=channel;
		}

	}
	
}
