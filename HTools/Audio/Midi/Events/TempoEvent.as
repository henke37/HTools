package HTools.Audio.Midi.Events {
	
	public class TempoEvent extends MidiEvent {

		public var microSecondsPerQuaterNote:uint;
		
		public function TempoEvent(mspqn:uint) {
			microSecondsPerQuaterNote=mspqn;
			super(0xFF);
		}
		
		public function get bpm():Number {
			return 60000/microSecondsPerQuaterNote;
		}

	}
	
}
