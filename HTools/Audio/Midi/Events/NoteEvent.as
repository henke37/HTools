package HTools.Audio.Midi.Events {
	
	public class NoteEvent extends MidiEvent {

		public var note:uint;
		public var vel:uint;
		
		public var type:uint;
		
		public function NoteEvent(channel:uint,type:uint,note:uint,vel:uint=127) {
			super(channel);
			this.type=type;
			this.note=note;
			this.vel=vel;
		}

	}
	
}
