package HTools.Audio.MidiPlayer {
	import flash.utils.ByteArray;
	
	public class Voice {
		
		private var _instrument:Instrument;

		private var osc;
		
		private var envGen1;
		private var envGen2;
		
		private var active:Boolean;

		public function Voice() {
			// constructor code
		}
		
		public function reset():void {
			_instrument=null;
		}
		
		public function noteOff():void {
			
		}
		
		public function get free():Boolean { return !active; }
		
		public function noteOn(note:uint,vel:uint):void {
			trace("NoteOn:",note,vel,_instrument.name);
			
			var region:InstrumentRegion=_instrument.getRegionForNote(note,vel);
			if(!region) {
				trace("Out of region note ("+note+","+vel+") for instrument \""+_instrument.name+"\"!");
				return;
			}
			var sample:Sample=region.sample;
			
			
			active=true;
		}
		
		internal function renderSamples(wantedSamples:uint,out:ByteArray):void {}
		
		public function set instrument(i:Instrument):void {
			_instrument=i;
		}

	}
	
}
