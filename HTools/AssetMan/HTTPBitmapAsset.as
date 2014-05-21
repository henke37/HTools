package HTools.AssetMan {
	import flash.display.*;
	import flash.net.*;
	import flash.events.Event;
	
	public class HTTPBitmapAsset extends HTTPBaseAsset {
		
		public var bitmap:BitmapData;
		
		private var loader:Loader;

		public function HTTPBitmapAsset(request:URLRequest) {
			super(request);
		}
		
		public override function load():void {
			super.load();
			loader=new Loader();
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE,loadComplete);
			loader.load(request);
		}
		
		private function loadComplete(e:Event):void {
			bitmap=Bitmap(loader.content).bitmapData;
			loadCompleted();
		}
		
		
		public override function unload():void {
			bitmap.dispose();
			bitmap=null;
			loader.close();
			loader.unload();
		}

	}
	
}
