package HTools.AssetMan {
	import flash.utils.ByteArray;
	
	public class Checksum extends BaseAsset {
		
		public var buffer:ByteArray;
		
		public var sum:uint;
		
		
		private const baseChunkLen:uint=1024*40;

		public function Checksum() {
			// constructor code
		}
		
		public override function get loadTotal():Number { return buffer.length; }
		public override function get loadProgress():Number { return _isLoaded?buffer.position:0; }
		
		
		public override function loadStep():Boolean {
			var buf:ByteArray=buffer;
			var loopEnd:uint=(baseChunkLen>buffer.bytesAvailable)?buffer.bytesAvailable:baseChunkLen;
			loopEnd+=buffer.position;
			
			var sumLoc:uint=sum;
			for(var i:uint=buffer.position;i<loopEnd;++i) {
				sumLoc+=buf[i];
			}
			sum=sumLoc;
			
			buffer.position=i;
			
			if(buffer.bytesAvailable==0) {
				loadCompleted();
				return true;
			} else {
				return false;
			}
		}
		
		public override function unload():void {
			buffer=null;
			sum=0;
			super.unload();
		}

	}
	
}
