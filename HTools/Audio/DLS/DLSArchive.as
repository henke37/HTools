package HTools.Audio.DLS {
	import flash.utils.ByteArray;
	import HTools.RIFF.*;
	
	import HTools.Audio.DLS.Chunks.*;
	import HTools.Audio.WAVE.*;
	
	public class DLSArchive {
		
		public var riffChunk:RIFFChunk;

		public function DLSArchive() {
			// constructor code
		}
		
		public function parse(data:ByteArray):void {
			var parser:ChunkParser=new ChunkParser();
			
			//dls chunks
			parser.registeredChunks["vers"]=versChunk.parseChunk;
			parser.registeredChunks["colh"]=colhChunk.parseChunk;
			parser.registeredChunks["insh"]=inshChunk.parseChunk;
			parser.registeredChunks["rgnh"]=rgnhChunk.parseChunk;
			parser.registeredChunks["wsmp"]=wsmpChunk.parseChunk;
			parser.registeredChunks["wlnk"]=wlnkChunk.parseChunk;
			parser.registeredChunks["art1"]=art1Chunk.parseChunk;
			parser.registeredChunks["ptbl"]=ptblChunk.parseChunk;
			
			//INFO chunks
			parser.registeredChunks["IARL"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IART"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ICMS"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ICMT"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ICOP"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ICRD"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IENG"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IGNR"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IKEY"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IMED"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["INAM"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["IPRD"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ISBJ"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ISFT"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ISRC"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ISRF"]=ZSTRChunk.parseChunk;
			parser.registeredChunks["ITCH"]=ZSTRChunk.parseChunk;
			
			//wave chunks
			parser.registeredChunks["fmt "]=fmtChunk.parseChunk;
			parser.registeredChunks["fact"]=factChunk.parseChunk;
			parser.registeredChunks["data"]=dataChunk.parseChunk;
			
			riffChunk=RIFFChunk(parser.parse(data));
		}

	}
	
}
