package HTools.AssetMan {
	import flash.utils.Dictionary;
	
	public class AssetGroup {
		
		public var name:String;
		
		private var assets:Dictionary;
		
		internal var active:Boolean;

		public function AssetGroup() {
			assets=new Dictionary();
		}
		
		public function addAsset(asset:BaseAsset):void {
			if(asset.name in assets) throw new Error("There already is an asset with the name \""+asset.name+"\"!");
			assets[asset.name]=asset;
		}
		
		public function loadAssets():void {
			for each(var asset:BaseAsset in assets) {
				if(asset.isLoaded) continue;
				asset.load();
			}
		}
		
		public function getAsset(assetName:String):BaseAsset {
			if(!active) throw new Error("Can't retrive assets from a non active asset group!");
			if(!(assetName in assets)) throw new ArgumentError("No asset in the asset group \""+name+"\ with the name \""+assetName+"\"!");
			return assets[assetName];
		}

	}
	
}
