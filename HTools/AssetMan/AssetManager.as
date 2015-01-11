package HTools.AssetMan {
	import flash.utils.*;
	import flash.events.*;
	import flash.display.Stage;
	
	use namespace assetInternal;
	
	public class AssetManager extends EventDispatcher {
		
		private var loadedAssets:Dictionary;
		private var _activeGroup:AssetGroup;
		
		assetInternal var allGroups:Dictionary;
		assetInternal var allAssets:Dictionary;
		
		private var loadQueue:Vector.<BaseAsset>;
		private var stage:Stage;

		public function AssetManager(stage:Stage) {
			loadedAssets=new Dictionary();
			allGroups=new Dictionary();
			allAssets=new Dictionary();
			
			loadQueue=new Vector.<BaseAsset>();
			this.stage=stage;
		}
		
		public function get activeGroup():AssetGroup { return _activeGroup; }
		
		public function activateGroup(groupName:String):void {
			var group:AssetGroup=groupByName(groupName);
			
			if(_activeGroup) {
				_activeGroup.active=false;
			}
			
			startLoadingGroup(group);
			
			group.active=true;
			_activeGroup=group;
		}
		
		public function get isLoading():Boolean {
			return loadQueue.length>0;
		}
		
		public function preloadGroup(groupName:String):void {
			var group:AssetGroup=groupByName(groupName);
			
			startLoadingGroup(group);
		}
		
		private function startLoadingGroup(group:AssetGroup):void {
			for each(var asset:BaseAsset in group.assets) {
				if(asset.isLoaded) continue;
				if(asset.isLoading) continue;
				if(loadQueue.indexOf(asset)!=-1) continue;
				loadQueue.push(asset);
			}
			
			if(loadQueue.length>=0) enableLoadingPump();
		}
		
		private function groupByName(groupName:String):AssetGroup {
			if(!(groupName in allGroups)) throw new ArgumentError("No group with the name \""+groupName+"\"!");
			return allGroups[groupName];
		}
		
		private function enableLoadingPump():void {
			stage.addEventListener(Event.ENTER_FRAME,loadingPump);
		}
		private function disableLoadingPump():void {
			stage.removeEventListener(Event.ENTER_FRAME,loadingPump);
		}
		
		private function loadingPump(e:Event):void {
			try  {
				var done:Boolean=false;
				var endTime:int=getTimer()+pumpBudget;
				loadQueue.sort(orderAssets);
				for(;;) {
					if(loadQueue.length==0) {
						done=true;
						break;
					}
					var asset:BaseAsset=loadQueue[loadQueue.length-1];
					if(asset.isLoaded) {
						trace("Completed loading asset \""+asset.name+"\". T=",getTimer());
						loadQueue.length--;
						continue;
					}
					if(!asset.isLoading) {
						trace("Starting load of asset \""+asset.name+"\". T=",getTimer());
						asset.load();
					}
					asset.loadStep();
					if(getTimer()>=endTime) break;
				}
				if(done) disableLoadingPump();
			} catch(err:Error) {
				disableLoadingPump();
				throw err;
			}
		}
		
		private function orderAssets(a:BaseAsset,b:BaseAsset):int {
			return a.priority-b.priority;
		}
		
		private function get pumpBudget():int {
			return 1/stage.frameRate * 0.9;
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
		
		public function makeAppendedGroup(groupName:String,baseGroupName:String,assetList:Vector.<String>):AssetGroup {
			var old:AssetGroup=allGroups[baseGroupName];
			var out:AssetGroup=old.clone(groupName);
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
