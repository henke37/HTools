package HTools.Audio.Midi.Events {
	
	public class ProgramChangeEvent extends MidiEvent {
		
		public var program:uint;

		public function ProgramChangeEvent(channel:uint,program:uint) {
			super(channel);
			this.program=program;
		}

	}
	
}
