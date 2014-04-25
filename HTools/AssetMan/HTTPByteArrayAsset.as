package HTools.AssetMan {
	import flash.net.*;
	import flash.utils.ByteArray;
	
	public class HTTPByteArrayAsset extends HTTPBaseAsset {
		
		private var loader:URLLoader;
		public var byteArray:ByteArray;

		public function HTTPByteArrayAsset(request:URLRequest) {
			super(request);
		}
		
		public override function load():void {
			loader=new URLLoader();
			loader.dataFormat=URLLoaderDataFormat.BINARY;
			loader.load(request);
		}
		
		public override function unload():void {
			if(loader) {
				loader.close();
				loader=null;
			}
			byteArray.clear();
			byteArray=null;
		}

	}
	
}
