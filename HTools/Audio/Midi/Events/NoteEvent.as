package HTools.Audio.Midi.Events {
	
	public class NoteEvent extends MidiEvent {

		public var note:uint;
		public var vel:uint;
		
		public var type:uint;
		
		public static const NOTE_ON:uint=0x90;
		public static const NOTE_OFF:uint=0x80;
		public static const NOTE_AFTERTOUCH:uint=0xA0;
		
		public function NoteEvent(channel:uint,type:uint,note:uint,vel:uint=127) {
			super(channel);
			this.type=type;
			this.note=note;
			this.vel=vel;
		}
		
		public function toString():String {
			var o:String;
			const b:Object={0x90: "[NoteOn",0x80: "[NoteOff",0xA0: "[NoteAftertouch"};
			o=b[type];
			o+=" "+note+" "+vel+"]";
			return o;
		}

	}
	
}
