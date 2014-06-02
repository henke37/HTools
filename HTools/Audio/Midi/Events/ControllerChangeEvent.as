package HTools.Audio.Midi.Events {
	
	public class ControllerChangeEvent extends MidiEvent {
		
		public var controller:uint;
		public var data:uint;
		
		public static const LSD_OFFSET:uint=32;
		
		public static const BANK_SELECT:uint=0;
		
		public static const MODULATION:uint=1;
		public static const VOL:uint=7;
		public static const PAN:uint=10;
		public static const EXPRESSION:uint=11;
		public static const SUSTAIN_PEDAL:uint=64;
		
		public static const NRPN_MSD:uint=99;
		public static const NRPN_LSD:uint=98;
		public static const RPN_MSD:uint=101;
		public static const RPN_LSD:uint=100;
		public static const DATA_ENTRY_MSD:uint=6;
		public static const DATA_ENTRY_LSD:uint=6+LSD_OFFSET;
		
		public static const ALL_CONTROLLERS_OFF:uint=121;
		public static const ALL_NOTES_OFF:uint=123;

		public function ControllerChangeEvent(channel:uint,controller:uint,data:uint) {
			super(channel);
			this.controller=controller;
			this.data=data;
		}

	}
	
}
