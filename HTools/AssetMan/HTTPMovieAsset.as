package HTools.AssetMan {
	import flash.display.*;
	import flash.events.*;
	
	public class HTTPMovieAsset extends HTTPBaseAsset {
		
		public var movie:Sprite;
		
		private var loader:Loader;

		public function HTTPMovieAsset(request:URLRequest) {
			super(request);
		}
		
		public override function load():void {
			super.load();
			loader=new Loader();
			loader.contentLoaderInfo.addEventListener(Event.COMPLETE,loadComplete);
			loader.load(request);
		}
		
		private function loadComplete(e:Event):void {
			movie=loader.content;
			loadCompleted();
		}
		
		public function unload():void {
			loader.close();
			loader.unloadAndStop();
			movie=null;
		}

	}
	
}
