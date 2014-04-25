package HTools.AssetMan {
	import flash.net.URLRequest;
	
	public class HTTPBaseAsset extends BaseAsset {
		
		public var request:URLRequest;

		public function HTTPBaseAsset(request:URLRequest) {
			this.request=request;
		}

	}
	
}
