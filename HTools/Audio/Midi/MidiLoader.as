package HTools.Audio.Midi {
	import HTools.Audio.Midi.Events.*;
	
	import flash.utils.*;
	
	public class MidiLoader {
		
		private var events:Vector.<MidiEvent>;
		private var parser:MidiParser;

		public function MidiLoader() {
			events=new Vector.<MidiEvent>();
			parser=new MidiParser(this);
		}
		
		public function parse(data:ByteArray):void {
			parser.parse(data);
		}
		
		private function addEvent(event:MidiEvent):void {
			event.deltaTime=parser.deltaTime;
		}
		
		internal function noteOn(channel:uint,note:uint,vel:uint):void {
			addEvent(new NoteEvent(channel,0x90,note,vel));
		}
		
		internal function noteOff(channel:uint,note:uint,vel:uint):void {
			addEvent(new NoteEvent(channel,0x80,note,vel));
		}
		
		internal function afterTouchNote(channel:uint,note:uint,vel:uint):void {
			addEvent(new NoteEvent(channel,0xA0,note,vel));
		}
		
		internal function afterTouchChannel(channel:uint,vel:uint):void {
			
		}
		
		internal function controller(channel:uint,controller:uint,value:uint):void {
			addEvent(new ControllerChangeEvent(channel,controller,value));
		}
		
		internal function programChange(channel:uint,program:uint):void {
			addEvent(new ProgramChangeEvent(channel,program));
		}
		
		internal function textEvent(type:uint,text:String):void {
			addEvent(new TextEvent(type,text));
			//trace(text);
		}
		
		internal function tempo(t:uint):void {
			addEvent(new TempoEvent(t));
		}
		
		internal function endOfTrack():void {
			addEvent(new EndOfTrackEvent());
		}

	}
	
}
