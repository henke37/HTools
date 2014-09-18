package HTools.AssetMan {
	import flash.events.EventDispatcher;
	import flash.events.Event;
	
	public class BaseAsset extends EventDispatcher {
		
		public var priority:int;
		
		public var name:String;
		
		internal var manager:AssetManager;
		
		protected var _isLoaded:Boolean;
		protected var _isLoading:Boolean;

		public function BaseAsset() {
			// constructor code
		}
		
		public function get isLoaded():Boolean { return _isLoaded; }
		public function get isLoading():Boolean { return _isLoading; }
		
		public function get loadTotal():Number { return 1; }
		public function get loadProgress():Number { return _isLoaded?1:0; }
		
		public function get loadRatio():Number { return loadProgress/loadTotal; }
		
		public function load():void {
			if(_isLoaded) throw new Error("Can't load something that is already loaded!");
			if(_isLoading) throw new Error("Already loading!");
			_isLoading=true;
			dispatchEvent(new Event(Event.INIT));
		}
		
		/** 
		@return True if the load is finished
		*/
		public function loadStep():Boolean { return true; }

		protected function loadCompleted():void {
			_isLoaded=true;
			_isLoading=false;
			dispatchEvent(new Event(Event.COMPLETE));
		}
		
		public function unload():void {
			dispatchEvent(new Event(Event.UNLOAD));
			_isLoaded=false;
			_isLoading=false;
		}
	}
	
}
