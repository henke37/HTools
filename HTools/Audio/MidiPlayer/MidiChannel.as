package HTools.Audio.MidiPlayer {
	import HTools.Audio.Midi.Events.*;
	
	public class MidiChannel {
		private static const NOTE_MAX:uint=256;
		
		private var note2Voice:Vector.<Voice>;
		
		private var instrument:Instrument;
		
		private var player:Player;
		
		//Controllers
		private var selectedBank:uint;
		private var vol:uint;
		private var expression:uint;

		public function MidiChannel(player:Player) {
			this.player=player;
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
		}
		
		private function controllerEvent(evt:ControllerChangeEvent):void {
			switch(evt.controller) {
				
				case ControllerChangeEvent.BANK_SELECT:
					selectedBank=evt.data;
				break;
				
				case ControllerChangeEvent.VOL:
				case ControllerChangeEvent.PAN:
				case ControllerChangeEvent.EXPRESSION:
				break;
				
				case ControllerChangeEvent.ALL_CONTROLLERS_OFF:
					resetControllers();
				break;
				
				case ControllerChangeEvent.ALL_NOTES_OFF:
					allOff();
				break;
			}
		}
		
		public function resetControllers():void {
			selectedBank=0;
			vol=1;
			expression=1;
		}

		public function allOff():void {
			for each(var voice:Voice in note2Voice) {
				if(!voice) continue;
				voice.noteOff();
			}
		}
		
		private function programChange(evt:ProgramChangeEvent):void {
			const newInst:Instrument=player.instrumentLoader.getInstrumentById(evt.program,selectedBank);
			if(!newInst) trace("Bad program change",evt.program,selectedBank);
			instrument=newInst;
		}
		
		private function noteEvent(evt:NoteEvent):void {
			var voice:Voice=note2Voice[evt.note];
			
			if(evt.type==NoteEvent.NOTE_AFTERTOUCH) {
				return;
			}
			
			if(voice && (evt.type==NoteEvent.NOTE_OFF || instrument.selfExclusive)) {
				voice.noteOff();
			}
			
			if(evt.type==NoteEvent.NOTE_OFF) {
				note2Voice[evt.note]=null;
				return;
			}
			
			
			//forcibly select instrument 0 if the song hasn't selected any instrument already
			instrument||=player.instrumentLoader.getInstrumentById(0,selectedBank);
			instrument||=player.instrumentLoader.getInstrumentById(0,0);
			
			voice||=player.voiceMan.getVoice();
			
			voice.instrument=instrument;
			
			voice.noteOn(evt.note,evt.vel);
		}

	}
	
}
