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
		
		private var envGen1Samples:ByteArray;
		private var envGen2Samples:ByteArray;
		private var lfoSamples:ByteArray;
		
		public var active:Boolean;
		
		private var region:InstrumentRegion;
		
		private var connections:Vector.<art1ChunkConnection>;
		
		private var keyOnVel:uint;
		private var note:uint;
		
		
		private static const BYTES_PER_MONO_SAMPLE:uint=4;

		public function Voice() {
			osc=new Oscillator(this);
			envGen1=new EnvelopeGenerator(this);
			envGen2=new EnvelopeGenerator(this);
			lfo=new LowFrequencyOscillator(this);
			
			connections=defaultConnections();
			
			envGen1Samples=new ByteArray();
			envGen2Samples=new ByteArray();
			lfoSamples=new ByteArray();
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
			
			osc.prepareNote(region);
			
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
				
				case art1ChunkConnection.TRN_CONCAVE:
					return NaN;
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
					return decodeAttunation(keyOnVel);
				break;
				case art1ChunkConnection.SRC_KEYNUMBER:
					return noteToFreq(note);
				break;
				
				case art1ChunkConnection.SRC_CC1:
					return _channel.modWheel;
				case art1ChunkConnection.SRC_CC7:
					return decodeAttunation(_channel.vol);
				case art1ChunkConnection.SRC_CC10:
					return _channel.pan;
				case art1ChunkConnection.SRC_CC11:
					return decodeAttunation(_channel.expression);
				
				case art1ChunkConnection.SRC_RPN0:
					return _channel.modDepth;
				case art1ChunkConnection.SRC_RPN1:
					return _channel.fineTune;
				case art1ChunkConnection.SRC_RPN2:
					return _channel.coarseTune;
				break;
				
				case art1ChunkConnection.SRC_PITCHWHEEL:
					return _channel.pitchBend;
				break;
				
				case art1ChunkConnection.SRC_EG1:
				case art1ChunkConnection.SRC_EG2:
				case art1ChunkConnection.SRC_LFO:
					return 0;//these sources only do sample output
				break;
				
				default:
					throw new Error("Unimplemented source "+source+" $"+source.toString(16));
			}
		}
		
		private static function decodeAttunation(att:uint):Number {
			return dbToRatio(attToDb(att));
		}
		
		private static function attToDb(att:uint):Number {
			return 20*log10((127*127)/(att*att));
		}
		
		private static function dbToRatio(db:Number):Number {
			return NaN;
			throw new Error("Unimplemented!");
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
			return Math.log(n)*Math.LOG2E;
		}
		
		private static function log10(n:Number):Number {
			return Math.log(n)*Math.LOG10E;
		}
		
		internal function renderSamples(wantedSamples:uint,out:ByteArray):void {
			
			var pitch:ByteArray=new ByteArray();
			var attenuation:ByteArray=new ByteArray();
			
			envGen1Samples.length=BYTES_PER_MONO_SAMPLE*wantedSamples;
			envGen2Samples.length=BYTES_PER_MONO_SAMPLE*wantedSamples;
			lfoSamples.length=BYTES_PER_MONO_SAMPLE*wantedSamples;
			
			envGen1.generateSamples(envGen1Samples,wantedSamples);
			envGen2.generateSamples(envGen2Samples,wantedSamples);
			lfo.generateSamples(lfoSamples,wantedSamples);
			
			generateConnectionSamples(pitch,wantedSamples,art1ChunkConnection.DST_PITCH);
			generateConnectionSamples(attenuation,wantedSamples,art1ChunkConnection.DST_ATTENUATION);
			
			osc.renderSamples(wantedSamples,out,pitch,attenuation);
		}
		
		private function generateConnectionSamples(data:ByteArray,wantedSamples:uint,destination:uint):void {
			var i:uint;
			const base:Number=getSumConnectionValue(destination);
			
			data.length=BYTES_PER_MONO_SAMPLE*wantedSamples;
			data.position=0;
			for(i=0;i<wantedSamples;++i) {
				data.writeFloat(base);
			}
			
			conLoop: for each(var con:art1ChunkConnection in connections) {
				if(!con) continue;
				if(con.destination!=destination) continue;
				if(con.scale==0) continue;
				//assumption: there will be no sample only sources in the controll field
				var samples:ByteArray;
				switch(con.source) {
					case art1ChunkConnection.SRC_EG1:
						samples=envGen1Samples;
					break;
					case art1ChunkConnection.SRC_EG2:
						samples=envGen2Samples;
					break;
					case art1ChunkConnection.SRC_LFO:
						samples=lfoSamples;
					break;
					default:
						continue conLoop;
					break;
				}
				samples.position=0;
				data.position=0;
				
				for(i=0;i<wantedSamples;++i) {
					var v:Number=data.readFloat();
					var v2:Number=samples.readFloat();
					v2*=getSingleConnectionSourceValue(con.control);
					v2*=con.scale;
					v2=doConTransform(v2,con.transform);
					v+=v2;
					data.position-=BYTES_PER_MONO_SAMPLE;
					data.writeFloat(v);
				}
			}
		}
		
		public function set instrument(i:Instrument):void {
			_instrument=i;
		}
		
		public function set channel(c:MidiChannel):void {
			_channel=c;
		}

	}
	
}
