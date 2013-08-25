package HTools.Audio.MidiPlayer {
	import HTools.Audio.Midi.Events.*;
	
	public class MidiChannel {
		private static const NOTE_MAX:uint=256;
		
		private var note2Voice:Vector.<Voice>;
		
		private var instrument:Instrument;
		
		private var player:Player;

		public function MidiChannel(player:Player) {
			this.player=player;
			note2Voice=new Vector.<Voice>(NOTE_MAX,true);
		}
		
		internal function dispatchEvent(evt:MidiEvent):void {
			if(evt is NoteEvent) {
				noteEvent(NoteEvent(evt));
			}
			if(evt is ProgramChangeEvent) {
				programChange(ProgramChangeEvent(evt));
			}
		}
		
		private function programChange(evt:ProgramChangeEvent):void {
			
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
			
			voice||=player.voiceMan.getVoice();
			
			voice.instrument=instrument;
			
			voice.noteOn(evt.note,evt.vel);
		}

	}
	
}
