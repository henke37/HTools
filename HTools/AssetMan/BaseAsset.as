package HTools.AssetMan {
	
	public class BaseAsset {
		
		public var name:String;
		
		internal var manager:AssetManager;
		
		private var _isLoaded:Boolean;

		public function BaseAsset() {
			// constructor code
		}
		
		public function get isLoaded():Boolean { return _isLoaded; }
		
		public function load():void {
			manager.assetLoaded(this);
			_isLoaded=true;
		}
		public function unload():void {
			manager.assetUnloaded(this);
			_isLoaded=false;
		}
	}
	
}
