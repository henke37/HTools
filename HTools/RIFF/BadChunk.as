package HTools.RIFF {
	
	public class BadChunk extends Chunk {

		public function BadChunk(tag:String) {
			super(tag);
		}
		
		public override function toXML():XML {
			return <badChunk tag={tag} />;
		}

	}
	
}
