package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	import HTools.Audio.DLS.Chunks.*;
	
	public class Instrument {
		
		public var name:String;
		
		public var bankHigh:uint;
		public var bankLow:uint;
		public var instrumentId:uint;
		public var drumkit:Boolean;
		
		public var selfExclusive:Boolean=true;
		
		public var regions:Vector.<InstrumentRegion>;

		public function Instrument() {
			// constructor code
		}
		
		public function getRegionForNote(key:uint,vel:uint=0xFF):InstrumentRegion {
			for each(var region:InstrumentRegion in regions) {
				if(region.matchesNote(key,vel)) return region;
			}
			return null;
		}
		
		internal static function loadFromDLSChunk(loader:InstrumentLoader,ins:LISTChunk):Instrument {
			if(ins.listType!="ins ") throw new ArgumentError("The instrument chunk must have a list type of \"ins \"!");
			const inst:Instrument=new Instrument();
			const insh:inshChunk=inshChunk(ins.getChunkByType("insh"));
			if(!insh) throw new ArgumentError("All instruments require an insh chunk!")
			const info:INFOChunk=INFOChunk(ins.getChunkByType("INFO"));
			const masterArt:LISTChunk=LISTChunk(ins.getChunkByType("lart"));
			const regionsChunk:LISTChunk=LISTChunk(ins.getChunkByType("lrgn"));
			
			inst.instrumentId=insh.instrumentId;
			inst.bankHigh=insh.bankHigh;
			inst.bankLow=insh.bankLow;
			inst.drumkit=insh.drumkit;
			
			if(info) {
				inst.name=info.attributes["INAM"];
			}
			
			if(insh.regionCount!=regionsChunk.subchunks.length) throw new RangeError("The insh region count must match the number of actual region chunks!");
			
			inst.regions=new Vector.<InstrumentRegion>(insh.regionCount,true);
			
			for (var regionIndex:uint=0;regionIndex<regionsChunk.subchunks.length;++regionIndex) {
				var regionChunk:LISTChunk=LISTChunk(regionsChunk.subchunks[regionIndex]);
				var region:InstrumentRegion=InstrumentRegion.loadFromDLSChunk(loader,regionChunk);
				inst.regions[regionIndex]=region;
			}
			
			return inst;
		}

	}
	
}
