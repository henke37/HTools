package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	import HTools.Audio.DLS.DLSArchive;
	import HTools.Audio.DLS.Chunks.*;
	
	public class InstrumentLoader {
		
		private var riffRoot:LISTChunk;
		
		public var instruments:Vector.<Instrument>;
		
		private var ptblLut:Vector.<uint>;

		public function InstrumentLoader() {
			// constructor code
		}
		
		public function loadFromDLS(dls:DLSArchive):void {
			riffRoot=dls.riffChunk;
			
			//loadSamples();
			loadInstruments();//must be after samples, since instruments will reference samples
		}
		
		private function loadInstruments():void {
			
			const colh:colhChunk=colhChunk(riffRoot.getChunkByType("colh"));
			if(!colh) throw new ArgumentError("All DLS files must contain a \"colh\" chunk!");
			
			const lins:LISTChunk=LISTChunk(riffRoot.getChunkByType("lins"));
			
			if(colh.instrumentCount!=lins.subchunks.length) throw new RangeError("The instrumentcount must match the colh value!");
			instruments=new Vector.<Instrument>(colh.instrumentCount,true);
			
			for(var instrumentIndex:uint=0;instrumentIndex<lins.subchunks.length;++instrumentIndex) {
				var ins:LISTChunk=LISTChunk(lins.subchunks[instrumentIndex]);
				var inst:Instrument=Instrument.loadFromDLSChunk(this,ins);
				instruments[instrumentIndex]=inst;
			}
		}
		
		public function getInstrumentById(instrumentId:uint,bankHigh:uint=0,bankLow:uint=0,drumkit:Boolean=false):Instrument {
			for each(var instrument:Instrument in instruments) {
				if(instrument.instrumentId!=instrumentId) continue;				
				if(instrument.bankHigh!=bankHigh) continue;
				if(instrument.bankLow!=bankLow) continue;
				if(instrument.drumkit!=drumkit) continue;
				return instrument;
			}
			return null;
		}
		
		public function getSampleByTableIndex(index:uint):Sample {
			const ptbl:ptblChunk=ptblChunk(riffRoot.getChunkByType("ptbl"));
			if(!ptbl) throw new ArgumentError("All DLS files must contain a \"ptbl\" chunk!");
			
			var pointer:uint=ptbl.pointerTable[index];
			
			const wvpl:LISTChunk=LISTChunk(riffRoot.getChunkByType("wvpl"));
			if(!wvpl) throw new ArgumentError("All DLS files must contain a \"wvpl\" chunk!");
			
			const waveChunk:LISTChunk=LISTChunk(wvpl.getChunkByPointer(pointer));
			if(!waveChunk) throw new RangeError("Wave pool pointer is bad for index "+index+"!");
			
			return Sample.loadFromDLSChunk(waveChunk);
		}
		

	}
	
}
