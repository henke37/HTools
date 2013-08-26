package HTools.RIFF {
	
	import flash.utils.*;
	
	public class INFOChunk extends LISTChunk {
		
		public var attributes:Object;

		public function INFOChunk(listType:String="INFO") {
			super(listType);
			
			attributes={};
		}
		
		private function buildSubchunks():void {
			subchunks.length=0;
			for(var key:String in attributes) {
				var zChunk:ZSTRChunk=new ZSTRChunk(key);
				zChunk.value=attributes[key];
				subchunks.push(zChunk);
			}
		}
		
		public override function writeChunk():ByteArray {
			buildSubchunks();
			return super.writeChunk();
		}
		
		protected override function postParse():void {
			for each(var chunk:ZSTRChunk in subchunks) {
				attributes[chunk.tag]=chunk.value;
			}
		}

	}
	
}
