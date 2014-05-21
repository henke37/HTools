package HTools.AssetMan {
	import flash.utils.Dictionary;
	import flash.events.EventDispatcher;
	import flash.events.Event;
	
	public class AssetManager extends EventDispatcher {
		
		private var loadedAssets:Dictionary;
		private var _activeGroup:AssetGroup;
		
		private var allGroups:Dictionary;
		private var allAssets:Dictionary;

		public function AssetManager() {
			loadedAssets=new Dictionary();
			allGroups=new Dictionary();
			allAssets=new Dictionary();
		}
		
		public function get activeGroup():AssetGroup { return _activeGroup; }
		
		public function activateGroup(groupName:String):void {
			if(!(groupName in allGroups)) throw new ArgumentError("No group with the name \""+groupName+"\"!");
			var group:AssetGroup=allGroups[groupName];
			
			if(_activeGroup) {
				_activeGroup.active=false;
			}
			
			group.loadAssets();
			
			group.active=true;
			_activeGroup=group;
		}
		
		public function addAsset(asset:BaseAsset):void {
			if(asset.name in allAssets) throw new ArgumentError("There is already an asset with the name \""+asset.name+"\"!");
			asset.addEventListener(Event.COMPLETE,assetLoaded);
			asset.addEventListener(Event.UNLOAD,assetUnloaded);
			allAssets[asset.name]=asset;
		}
		
		public function makeGroup(groupName:String,assetList:Vector.<String>):AssetGroup {
			var out:AssetGroup=new AssetGroup();
			out.name=groupName;
			for each(var assetName:String in assetList) {
				if(!(assetName in allAssets)) throw new ArgumentError("No asset with the name \""+assetName+"\"!");
				var asset:BaseAsset=allAssets[assetName];
				out.addAsset(asset);
			}
			allGroups[groupName]=out;
			return out;
		}
		
		private function assetLoaded(evt:Event):void {
			const asset:BaseAsset=BaseAsset(evt.currentTarget);
			loadedAssets[asset.name]=asset;
		}
		
		private function assetUnloaded(evt:Event):void {
			const asset:BaseAsset=BaseAsset(evt.currentTarget);
			delete loadedAssets[asset.name];
		}

	}
	
}
