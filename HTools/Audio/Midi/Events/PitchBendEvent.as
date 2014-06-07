package HTools.Audio.Midi.Events {
	
	public class PitchBendEvent extends MidiEvent {
		public var pitch:uint;

		public function PitchBendEvent(channel:uint,pitch:uint) {
			super(channel);
			this.pitch=pitch;
		}

	}
	
}
