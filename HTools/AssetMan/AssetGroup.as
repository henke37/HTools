package HTools.AssetMan {
	import flash.utils.Dictionary;
	import flash.events.*;
	
	use namespace assetInternal;
	
	public class AssetGroup extends EventDispatcher {
		
		public var name:String;
		
		assetInternal var assets:Dictionary;
		
		internal var active:Boolean;

		public function AssetGroup() {
			assets=new Dictionary();
		}
		
		public function addAsset(asset:BaseAsset):void {
			if(asset.name in assets) throw new Error("There already is an asset with the name \""+asset.name+"\"!");
			asset.addEventListener(Event.COMPLETE,assetLoaded);
			assets[asset.name]=asset;
		}
		
		public function get isLoaded():Boolean {
			for each(var asset:BaseAsset in assets) {
				if(asset.isLoaded) continue;
				return false;
			}
			return true;
		}
		
		public function clone(newName:String):AssetGroup {
			var dup:AssetGroup=new AssetGroup();
			dup.name=newName;
			for(var assetName:String in this.assets) {
				dup.assets[assetName]=this.assets[assetName];
			}
			return dup;
		}
		
		public function getAsset(assetName:String):BaseAsset {
			if(!active) throw new Error("Can't retrive assets from a non active asset group!");
			if(!(assetName in assets)) throw new ArgumentError("No asset in the asset group \""+name+"\" with the name \""+assetName+"\"!");
			return assets[assetName];
		}
		
		public function get loadingProgress():Number {
			var progressSum:Number=0;
			var totalSum:Number=0;
			for each(var asset:BaseAsset in assets) {
				if(asset.loadProgress>asset.loadTotal) {
					trace("Asset claims to be loaded past the total!");
					continue;
				}
				progressSum+=asset.loadRatio;
				totalSum+=1;
			}
			const progress:Number=progressSum/totalSum;
			return progress;
		}
		
		private function assetLoaded(e:Event):void {
			const asset:BaseAsset=BaseAsset(e.currentTarget);
			if(this.isLoaded) {
				dispatchEvent(new Event(Event.COMPLETE));
			}
		}

	}
	
}
