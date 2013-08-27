package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	
	import HTools.Audio.DLS.DLSArchive;
	import HTools.Audio.DLS.Chunks.*;
	
	public class InstrumentLoader {

		public function InstrumentLoader() {
			// constructor code
		}
		
		public function loadFromDLS(dls:DLSArchive):void {
			
			//trace(dls.riffChunk.toXML());
			
			var lins:LISTChunk=LISTChunk(dls.riffChunk.getChunkByType("lins"));
			
			for each(var ins:LISTChunk in lins.subchunks) {
				loadInsChunk(ins);
			}
		}
		
		private function loadInsChunk(ins:LISTChunk):void {
			var insh:inshChunk=inshChunk(ins.getChunkByType("insh"));
			var info:INFOChunk=INFOChunk(ins.getChunkByType("INFO"));
			var masterArt:LISTChunk=LISTChunk(ins.getChunkByType("lart"));
			var regions:LISTChunk=LISTChunk(ins.getChunkByType("lrgn"));
			
			if(info) {
				var name:String=info.attributes["INAM"];
			}
			
			//trace(insh.toXML().toXMLString(),name);
		}

	}
	
}
