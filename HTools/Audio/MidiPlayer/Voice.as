package HTools.Audio.MidiPlayer {
	import flash.utils.ByteArray;
	import HTools.Audio.DLS.Chunks.art1ChunkConnection;
	
	public class Voice {
		
		private var _instrument:Instrument;
		private var _channel:MidiChannel;

		private var osc:Oscillator;
		
		private var envGen1:EnvelopeGenerator;
		private var envGen2:EnvelopeGenerator;
		
		private var lfo:LowFrequencyOscillator;
		
		public var active:Boolean;
		
		private var region:InstrumentRegion;
		
		private var connections:Vector.<art1ChunkConnection>;
		
		private var keyOnVel:uint;
		private var note:uint

		public function Voice() {
			osc=new Oscillator(this);
			envGen1=new EnvelopeGenerator(this);
			envGen2=new EnvelopeGenerator(this);
			lfo=new LowFrequencyOscillator(this);
			
			connections=defaultConnections();
		}
		
		public function reset():void {
			_instrument=null;
			_channel=null;
			
			active=false;
			
			osc.reset();
			envGen1.reset();
			envGen2.reset();
			lfo.reset();
		}
		
		public function noteOff(note:uint,vel:uint):void {
			active=false;
			trace("NoteOff:",note,vel,_instrument.name);
			
			envGen1.noteOff();
			envGen2.noteOff();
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
			
			keyOnVel=vel;
			this.note=note;
			
			//init envelope generators and lfo based on note
			envGen1.attackTime  =getSumConnectionValue(art1ChunkConnection.DST_EG1_ATTACKTIME);
			envGen1.decayTime   =getSumConnectionValue(art1ChunkConnection.DST_EG1_DECAYTIME);
			envGen1.sustainLevel=getSumConnectionValue(art1ChunkConnection.DST_EG1_SUSTAINLEVEL);
			envGen1.releaseTime =getSumConnectionValue(art1ChunkConnection.DST_EG1_RELEASETIME);
			
			envGen2.attackTime  =getSumConnectionValue(art1ChunkConnection.DST_EG2_ATTACKTIME);
			envGen2.decayTime   =getSumConnectionValue(art1ChunkConnection.DST_EG2_DECAYTIME);
			envGen2.sustainLevel=getSumConnectionValue(art1ChunkConnection.DST_EG2_SUSTAINLEVEL);
			envGen2.releaseTime =getSumConnectionValue(art1ChunkConnection.DST_EG2_RELEASETIME);
			
			lfo.startDelay=getSumConnectionValue(art1ChunkConnection.DST_LFO_STARTDELAY);
			lfo.frequency =getSumConnectionValue(art1ChunkConnection.DST_LFO_FREQUENCY);
			
			//and then start them
			envGen1.init();
			envGen2.init();
			lfo.init();
			
			active=true;
		}
		
		private function getSumConnectionValue(dst:uint):Number {
			var v:Number=0;
			for each(var con:art1ChunkConnection in connections) {
				if(!con) continue;
				if(con.destination!=dst) continue;
				v+=getSingleConnectionValue(con);
			}
			return v;
		}
		
		private function getSingleConnectionValue(con:art1ChunkConnection):Number {
			var v:Number=1;
			v=getSingleConnectionSourceValue(con.control);
			v*=con.scale;
			v*=getSingleConnectionSourceValue(con.source);
			v=doConTransform(v,con.transform);
			return v;
		}
		
		private function doConTransform(v:Number,transform:uint):Number {
			switch(transform) {
				case art1ChunkConnection.TRN_NONE:
					return v;
				break;
				
				//case art1ChunkConnection.TRN_CONCAVE:
					
				break;
				
				default:
					throw new Error("Unimplemented!");
				break;
			}
		}
		
		private function getSingleConnectionSourceValue(source:uint):Number {
			switch(source) {
				case art1ChunkConnection.SRC_NONE:
					return 1;
				break;
				
				case art1ChunkConnection.SRC_KEYONVELOCITY:
					return keyOnVel;
				break;
				case art1ChunkConnection.SRC_KEYNUMBER:
					return note;
				break;
				
				case art1ChunkConnection.SRC_CC1:
					return _channel.modWheel;
				case art1ChunkConnection.SRC_CC7:
					return _channel.vol;
				case art1ChunkConnection.SRC_CC10:
					return _channel.pan;
				case art1ChunkConnection.SRC_CC11:
					return _channel.expression;
				
				case art1ChunkConnection.SRC_RPN0:
					return _channel.modDepth;
				case art1ChunkConnection.SRC_RPN1:
					return _channel.fineTune;
				case art1ChunkConnection.SRC_RPN2:
					return _channel.coarseTune;
				break;
				
				default:
					throw new Error("Unimplemented!");
			}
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
		
		public function set channel(c:MidiChannel):void {
			_channel=c;
		}

	}
	
}
