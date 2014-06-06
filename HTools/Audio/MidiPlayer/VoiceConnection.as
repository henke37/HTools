package HTools.Audio.MidiPlayer {
	
	public class VoiceConnection {
		
		public var source:uint;
		public var control:uint;
		public var destination:uint;
		
		public var transform:uint;

		public function VoiceConnection(source:uint,control:uint,destination:uint,transform:uint) {
			this.source=source;
			this.control=control;
			this.destination=destination;
			this.transform=transform;
		}

	}
	
}
