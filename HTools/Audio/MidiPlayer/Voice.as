package HTools.Audio.MidiPlayer {
	import flash.utils.ByteArray;
	
	public class Voice {
		
		private var _instrument:Instrument;

		private var osc:Oscillator;
		
		private var envGen1;
		private var envGen2;
		
		private var active:Boolean;

		public function Voice() {
			osc=new Oscillator();
		}
		
		public function reset():void {
			_instrument=null;
			
			osc.reset();
		}
		
		public function noteOff():void {
			
		}
		
		public function get free():Boolean { return !active; }
		
		public function noteOn(note:uint,vel:uint):void {
			trace("NoteOn:",note,vel,_instrument.name);
			
			const region:InstrumentRegion=_instrument.getRegionForNote(note,vel);
			if(!region) {
				trace("Out of region note ("+note+","+vel+") for instrument \""+_instrument.name+"\"!");
				return;
			}
			const sample:Sample=region.sample;
			
			const freq:Number=freqForNote(note);
			
			osc.prepareNote(sample,freq);
			
			active=true;
		}
		
		private static function freqForNote(note:uint):Number {
			return NaN;
		}
		
		internal function renderSamples(wantedSamples:uint,out:ByteArray):void {
			
			osc.renderSamples(wantedSamples,out);
		}
		
		public function set instrument(i:Instrument):void {
			_instrument=i;
		}

	}
	
}
