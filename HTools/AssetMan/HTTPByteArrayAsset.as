package HTools.AssetMan {
	import flash.net.*;
	import flash.utils.ByteArray;
	import flash.events.Event;
	
	public class HTTPByteArrayAsset extends HTTPBaseAsset {
		
		private var loader:URLLoader;
		public var byteArray:ByteArray;

		public function HTTPByteArrayAsset(request:URLRequest) {
			super(request);
		}
		
		public override function load():void {
			super.load();
			loader=new URLLoader();
			loader.dataFormat=URLLoaderDataFormat.BINARY;
			loader.addEventListener(Event.COMPLETE,loadComplete);
			loader.load(request);
		}
		
		private function loadComplete(e:Event):void {
			byteArray=loader.data;
			loadCompleted();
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
