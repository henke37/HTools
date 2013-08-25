package HTools.Audio.Midi.Events {
	
	public class TextEvent extends MidiEvent {
		
		public var type:uint;
		public var text:String;

		public function TextEvent(type:uint,text:String) {
			super(0xFF);
			this.type=type;
			this.text=text;
		}

	}
	
}
