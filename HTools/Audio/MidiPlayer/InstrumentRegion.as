package HTools.Audio.MidiPlayer {
	import HTools.RIFF.*;
	import HTools.Audio.DLS.Chunks.*;
	
	public class InstrumentRegion {
		
		public var sample:Sample;
		
		public var highKey:uint;
		public var lowKey:uint;
		public var highVel:uint;
		public var lowVel:uint;
		
		public var wsmp:wsmpChunk;

		public function InstrumentRegion() {
			// constructor code
		}
		
		public function matchesNote(key:uint,vel:uint=0xFF):Boolean {
			if(key<lowKey || key > highKey) return false;
			if(vel<lowVel || vel > highVel) return false;
			return true;
		}
		
		internal static function loadFromDLSChunk(loader:InstrumentLoader,regionChunk:LISTChunk):InstrumentRegion {
			if(regionChunk.listType!="rgn ") throw new ArgumentError("The region chunk must have a list type of \"rgn \"!");
			const region:InstrumentRegion=new InstrumentRegion();
			
			const rgnh:rgnhChunk=rgnhChunk(regionChunk.getChunkByType("rgnh"));
			if(!rgnh) throw new ArgumentError("All regions must have a \"rgnh\" chunk!");
			
			region.wsmp=wsmpChunk(regionChunk.getChunkByType("wsmp"));
			const wlnk:wlnkChunk=wlnkChunk(regionChunk.getChunkByType("wlnk"));
			if(!wlnk) throw new ArgumentError("All regions must have a \"wlnk\" chunk!");
			
			const lartChunk:LISTChunk=LISTChunk(regionChunk.getChunkByType("lart"));
			
			region.highKey=rgnh.highKey;
			region.lowKey=rgnh.lowKey;
			region.highVel=rgnh.highVel;
			region.lowVel=rgnh.lowVel;
			
			region.sample=loader.getSampleByTableIndex(wlnk.tableIndex);
			region.wsmp||=region.sample.wsmp;
			
			if(lartChunk) {
				
			}
			
			return region;
		}

	}
	
}
