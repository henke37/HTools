package HTools {
	
	import flash.media.*;
	import flash.net.*;
	
	public class SmartSound extends Sound{
	
		var initialbytes:uint;
		var url:URLRequest;
		var loadStarted:Boolean;
	
		public function SmartSound(url_p:URLRequest, initialsize:Number) {
			url=url_p;
			initialbytes=initialsize;
			loadStarted=false;
		}
	
		public function startLoad() {
			super.load(url);
			loadStarted=true;
		}
	
		public function isLoading() {
			return loadStarted && getBytesLoaded()!=getBytesTotal();
		}
	
		public function isLoaded() {
			return loadStarted && getBytesLoaded()==getBytesTotal();
		}
	
		public function getBytesLoaded() {
			if(loadStarted) {
				return super.getBytesLoaded();
			} else {
				return 0;
			}
		}
	
		public function getBytesTotal() {
			if(loadStarted && super.getBytesTotal()>0) {
				return super.getBytesTotal();
			} else if(initialbytes!=0) {
				return initialbytes;
			} else {
				return undefined;
			}
		}
	
	}

}