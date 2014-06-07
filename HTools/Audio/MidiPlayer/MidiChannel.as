package HTools.Audio.MidiPlayer {
	import HTools.Audio.Midi.Events.*;
	
	public class MidiChannel {
		private static const NOTE_MAX:uint=256;
		
		private var note2Voice:Vector.<Voice>;
		
		private var instrument:Instrument;
		
		private var player:Player;
		
		public var drumChannel:Boolean;
		
		public var pitchBend:uint;
		
		//Controllers
		private var selectedBank_high:uint;
		private var selectedBank_low:uint;
		public var modWheel:uint;
		public var vol:uint;
		public var pan:uint;
		public var expression:uint;
		private var selectedRPN_high:uint;
		private var selectedRPN_low:uint;
		
		//rpns
		public var modRange:uint;
		public var fineTune:uint;
		public var coarseTune:uint;
		public var modDepth:uint;

		public function MidiChannel(player:Player,drumChannel:Boolean) {
			this.player=player;
			this.drumChannel=drumChannel;
			reset();
		}
		
		public function reset():void {
			note2Voice=new Vector.<Voice>(NOTE_MAX,true);
			resetControllers();
			
			instrument=null;
		}
		
		internal function dispatchEvent(evt:MidiEvent):void {
			if(evt is NoteEvent) {
				noteEvent(NoteEvent(evt));
				return;
			}
			if(evt is ProgramChangeEvent) {
				programChange(ProgramChangeEvent(evt));
				return;
			}
			if(evt is ControllerChangeEvent) {
				controllerEvent(ControllerChangeEvent(evt));
				return;
			}
			
			if(evt is PitchBendEvent) {
				pitchBendEvent(PitchBendEvent(evt));
				return;
			}
		}
		
		private function pitchBendEvent(evt:PitchBendEvent):void {
			pitchBend=evt.pitch;
		}
		
		private function controllerEvent(evt:ControllerChangeEvent):void {
			switch(evt.controller) {
				
				case ControllerChangeEvent.BANK_SELECT:
					selectedBank_high=evt.data;
				break;
				case ControllerChangeEvent.BANK_SELECT | ControllerChangeEvent.LSD_OFFSET:
					selectedBank_low=evt.data;
				break;
				
				case ControllerChangeEvent.MODULATION:
					modWheel=evt.data;
				break;				
				case ControllerChangeEvent.VOL:
					vol=evt.data;
				break;
				case ControllerChangeEvent.PAN:
					pan=evt.data;
				break;
				case ControllerChangeEvent.EXPRESSION:
					expression=evt.data;
				break;
				
				case ControllerChangeEvent.RPN_MSD:
					selectedRPN_high=evt.data;
				break;
				case ControllerChangeEvent.RPN_LSD:
					selectedRPN_low=evt.data;
				break;
				
				case ControllerChangeEvent.DATA_ENTRY_MSD:
					dataEntry(evt.data,true);
				break;
				case ControllerChangeEvent.DATA_ENTRY_LSD:
					dataEntry(evt.data,false);
				break;
				
				case ControllerChangeEvent.ALL_CONTROLLERS_OFF:
					resetControllers();
				break;
				
				case ControllerChangeEvent.ALL_NOTES_OFF:
					allOff();
				break;
			}
		}
		
		private function dataEntry(value:uint,isMSD:Boolean):void {
			if(selectedRPN_high!=0) return;
			
			switch(selectedRPN_low) {
				case 0://pitch bend range
					modRange=value;
				break;
				case 1://fine tuning
					fineTune=value;
				break;
				case 2://coarse tuning
					coarseTune=value;
				break;
			}
		}
		
		public function resetControllers():void {
			selectedBank_high=0;
			selectedBank_low=0;
			selectedRPN_high=0x7F;
			selectedRPN_low=0x7F;
			vol=1;
			expression=1;
		}

		public function allOff():void {
			for each(var voice:Voice in note2Voice) {
				if(!voice) continue;
				//voice.noteOff();
			}
		}
		
		private function programChange(evt:ProgramChangeEvent):void {
			selectInstrument(evt.program);
		}
		
		private function selectInstrument(program:uint):void {
			var newInst:Instrument=player.instrumentLoader.getInstrumentById(program,selectedBank_high,selectedBank_low,drumChannel);
			if(!newInst) {
				trace("Bad program change, trying bank zero.",program,selectedBank_high,selectedBank_low,drumChannel);
				newInst=player.instrumentLoader.getInstrumentById(program,0,0,drumChannel);
				if(!newInst) {
					trace("Very bad program change, substituting program zero");
					newInst=player.instrumentLoader.getInstrumentById(0,0,0,drumChannel);
				}
			}
				
			instrument=newInst;
		}
		
		private function noteEvent(evt:NoteEvent):void {
			trace(evt);
			
			var voice:Voice=note2Voice[evt.note];
			
			if(evt.type==NoteEvent.NOTE_AFTERTOUCH) {
				return;
			}
			
			if(voice && (evt.type==NoteEvent.NOTE_OFF || instrument.selfExclusive)) {
				voice.noteOff(evt.note,evt.vel);
			}
			
			if(evt.type==NoteEvent.NOTE_OFF) {
				note2Voice[evt.note]=null;
				return;
			}
			
			
			//forcibly select instrument 0 if the song hasn't selected any instrument already
			if(!instrument) selectInstrument(0);
			
			voice||=player.voiceMan.getVoice();
			
			voice.channel=this;
			voice.instrument=instrument;
			
			voice.noteOn(evt.note,evt.vel);
		}

	}
	
}
