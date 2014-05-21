package HTools.AssetMan {
	import flash.events.EventDispatcher;
	import flash.events.Event;
	
	public class BaseAsset extends EventDispatcher {
		
		public var name:String;
		
		internal var manager:AssetManager;
		
		private var _isLoaded:Boolean;

		public function BaseAsset() {
			// constructor code
		}
		
		public function get isLoaded():Boolean { return _isLoaded; }
		
		public function get loadTotal():Number { return 1; }
		public function get loadProgress():Number { return _isLoaded?1:0; }
		
		public function load():void {
			loadCompleted()
		}

		protected function loadCompleted():void {
			dispatchEvent(new Event(Event.COMPLETE));
			_isLoaded=true;
		}
		
		public function unload():void {
			dispatchEvent(new Event(Event.UNLOAD));
			_isLoaded=false;
		}
	}
	
}
