package HTools.Audio.MidiPlayer {
	import flash.utils.ByteArray;
	
	public class Voice {
		
		private var _instrument:Instrument;

		private var osc:Oscillator;
		
		private var envGen1;
		private var envGen2;
		
		public var active:Boolean;
		
		private var region:InstrumentRegion;

		public function Voice() {
			osc=new Oscillator(this);
		}
		
		public function reset():void {
			_instrument=null;
			
			osc.reset();
		}
		
		public function noteOff(note:uint,vel:uint):void {
			active=false;
			trace("NoteOff:",note,vel,_instrument.name);
		}
		
		public function get free():Boolean { return !active; }
		
		public function noteOn(note:uint,vel:uint):void {
			trace("NoteOn:",note,vel,_instrument.name);
			
			region=_instrument.getRegionForNote(note,vel);
			if(!region) {
				trace("Out of region note ("+note+","+vel+") for instrument \""+_instrument.name+"\"!");
				return;
			}
			
			const freq:Number=noteToFreq(note);
			
			osc.prepareNote(region.sample);
			
			osc.freq=freq;
			
			active=true;
		}
		
		private function noteToFreq(note:uint):Number {
			const sample:Sample=region.sample;
			const u:Number=(note-sample.wsmp.unityNote)/Number(12);
			return sample.sampleRate*Math.pow(2,u);
		}
		
		/*private static function freqToNote(f:Number):uint {
			return (1200*log2(f/440)+6900)*65536;
		}*/
		
		private static function log2(n:Number):Number {
			return Math.log(n)/Math.log(2);
		}
		
		internal function renderSamples(wantedSamples:uint,out:ByteArray):void {
			
			osc.renderSamples(wantedSamples,out);
		}
		
		public function set instrument(i:Instrument):void {
			_instrument=i;
		}

	}
	
}
