package HTools.AssetMan {
	import flash.utils.ByteArray;
	
	public class Checksum extends BaseAsset {
		
		public var buffer:ByteArray;
		
		public var sum:uint;

		public function Checksum() {
			// constructor code
		}
		
		public override function get loadTotal():Number { return buffer.length; }
		public override function get loadProgress():Number { return _isLoaded?buffer.position:0; }
		
		
		public override function loadStep():Boolean {
			const baseChunkLen:uint=1024*40;

			var loopEnd:uint=(baseChunkLen>buffer.bytesAvailable)?buffer.bytesAvailable:baseChunkLen;
			loopEnd+=buffer.position;
			
			for(var i:uint=buffer.position;i<loopEnd;++i) {
				sum+=buffer[i];
			}
			
			buffer.position=i;
			
			if(buffer.bytesAvailable==0) {
				loadCompleted();
				return true;
			} else {
				return false;
			}
		}

	}
	
}
