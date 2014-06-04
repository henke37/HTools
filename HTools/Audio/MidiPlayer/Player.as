package HTools.Audio.MidiPlayer {
	
	import HTools.Audio.Midi.*;
	import HTools.Audio.Midi.Events.*;
	import HTools.Audio.DLS.DLSArchive;
	import flash.utils.ByteArray;
	
	public class Player {
		public var instrumentLoader:InstrumentLoader;
		
		private var channels:Vector.<MidiChannel>;
		
		internal var voiceMan:VoiceManager;
		
		private var events:Vector.<MidiEvent>;
		/** The index into the events vector for the next event to play. */
		private var eventsPointer:uint;
		private var samplesToNextEvent:uint;
		
		public var tickRate:uint;
		private var secsPerBeat:Number;
		
		public var requestMoreEvents:Function;
		
		private static const NUM_CHANS:uint=16;
		private static const DRUM_CHAN:uint=10;
		
		private static const SAMPLE_RATE:uint=44100;

		public function Player() {
			voiceMan=new VoiceManager();
			channels=new Vector.<MidiChannel>(NUM_CHANS,true);
			for(var channelIndex:uint=0;channelIndex<NUM_CHANS;++channelIndex) {
				channels[channelIndex]=new MidiChannel(this,channelIndex==DRUM_CHAN);
			}
			events=new Vector.<MidiEvent>();
		}
		
		public function reset():void {
			voiceMan.reset();
			bpm=120;
			events.length=0;
			eventsPointer=0;
			samplesToNextEvent=0;
		}
		
		public function loadDLS(archive:DLSArchive):void {
			instrumentLoader=new InstrumentLoader();
			instrumentLoader.loadFromDLS(archive);
		}
		
		/**
		@param wantedTime The length of time to render, in seconds
		@param out The ByteArray to write the generated samples to. It must already have enough space for the samples.*/
		public function executeEvents(wantedSamples:uint,out:ByteArray):void {
			
			for(;;) {
				if(samplesToNextEvent==0) {
					if(events.length==eventsPointer) {
						requestMoreEvents(events);
						eventsPointer=0;
					}
					var event:MidiEvent=events[eventsPointer++];
					
					dispatchEvent(event);
					
					if(event.deltaTime>0) {
						samplesToNextEvent=timeToSamples(ticksToTime(event.deltaTime));
					}
					//else samplesToNextEvent=0 is redundant here
				}
				
				if(samplesToNextEvent>0) {
					if(samplesToNextEvent>=wantedSamples) {
						//trace("Rendering ",wantedSamples," samples and exiting");
						voiceMan.renderSamples(wantedSamples,out);
						samplesToNextEvent-=wantedSamples;
						return;
					} else {
						//trace("Rendering ",samplesToNextEvent," samples and proceeding to next event");
						voiceMan.renderSamples(samplesToNextEvent,out);
						wantedSamples-=samplesToNextEvent;
					}
				} else {
					//trace("No time event");
				}
				
				
				if(event is EndOfTrackEvent) {
					break;
				}
			}
			
		}
		
		/**
		@return The time in seconds */
		private function ticksToTime(ticks:uint):Number {
			return ticks/tickRate*secsPerBeat;
		}
		
		private static function timeToSamples(s:Number):uint {
			return s*SAMPLE_RATE;
		}
		
		private static function samplesToTime(s:uint):Number {
			return s/SAMPLE_RATE;
		}
		
		private function dispatchEvent(evt:MidiEvent):void {
			var channel:MidiChannel;
			
			if(evt is TempoEvent) {
				setTempo(evt);
			}
			
			if(evt.channel==0xFF) {
				for each(channel in channels) {
					channel.dispatchEvent(evt);
				}
			} else {
				channel=channels[evt.channel];
				channel.dispatchEvent(evt);
			}
		}
		
		private function setTempo(evt:MidiEvent):void {
			const tempoEvent:TempoEvent=TempoEvent(evt);
			secsPerBeat=tempoEvent.microSecondsPerQuaterNote/1000000;
		}
		
		public function set bpm(v:Number):void {
			const bps:Number=v/60;
			secsPerBeat=1/bps;
		}

	}
	
}
