package HTools.Audio.Midi {
	import HTools.Audio.Midi.Events.*;
	
	public function mergeMidiTracks(tracks:Vector.<Vector.<MidiEvent>>):Vector.<MidiEvent> {
		var out:Vector.<MidiEvent>=new Vector.<MidiEvent>();
		
		var trackPositions:Vector.<uint>=new Vector.<uint>(tracks.length,true);
		var trackDelayCounters:Vector.<uint>=new Vector.<uint>(track.length,true);
		
		var hasMore:Boolean;
		do {
			hasMore=false;
			
tracksLoop:
			for(var trackIndex:uint=0;trackIndex<tracks.length;++trackIndex) {
				var track:Vector.<MidiEvent>=tracks[trackIndex];
				
trackEventLoop:
				for(;;) {
					if(trackPositions[trackIndex]>=track.length) continue tracksLoop;
					
					var nextEvent:MidiEvent=track[trackPositions[trackIndex]];
					
					if(trackDelayCounters[trackIndex] <nextEvent.deltaTime) {
						trackDelayCounters[trackIndex]++;
						break trackEventLoop;
					}
					
					trackDelayCounters[trackIndex]=0;
					
					if(!nextEvent is EndOfTrackEvent) {
						out.push(nextEvent);
					}
				
					trackPositions[trackIndex]++;
				}
				
				hasMore=true;
			}
		} while(hasMore);
		
		out.push( new EndOfTrackEvent());
		
		return out;
	}
}