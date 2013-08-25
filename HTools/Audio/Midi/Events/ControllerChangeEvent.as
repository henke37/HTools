package HTools.Audio.Midi.Events {
	
	public class ControllerChangeEvent extends MidiEvent {
		
		public var controller:uint;
		public var data:uint

		public function ControllerChangeEvent(channel:uint,controller:uint,data:uint) {
			super(channel);
			this.controller=controller;
			this.data=data;
		}

	}
	
}
