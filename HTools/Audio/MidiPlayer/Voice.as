package HTools.Audio.MidiPlayer {
	
	public class Voice {
		
		private var _instrument:Instrument;

		private var osc;
		
		private var envGen1;
		private var envGen2;

		public function Voice() {
			// constructor code
		}
		
		public function noteOff():void {
			
		}
		
		public function noteOn(note:uint,vel:uint):void {
			var region:InstrumentRegion=_instrument.getRegionForNote(note,vel);
			if(!region) {
				trace("Out of region note ("+note+","+vel+") for instrument \""+_instrument.name+"\"!");
				return;
			}
			var sample:Sample=region.sample;
		}
		
		public function set instrument(i:Instrument):void {
			_instrument=i;
		}

	}
	
}
