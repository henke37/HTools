package HTools {
	public class SmartSound extends Sound{
	
		var initialbytes:Number;
		var url:String
		var loadStarted:Boolean;
	
		public function SmartSound(url_p:String, initialsize:Number) {
			this.url=url_p;
			this.initialbytes=initialsize;
			this.loadStarted=false;
		}
	
		public function startLoad() {
			super.loadSound(this.url);
			this.loadStarted=true;
		}
	
		public function isLoading() {
			return this.loadStarted && this.getBytesLoaded()!=this.getBytesTotal();
		}
	
		public function isLoaded() {
			return this.loadStarted && this.getBytesLoaded()==this.getBytesTotal();
		}
	
		public function getBytesLoaded() {
			if(this.loadStarted) {
				return super.getBytesLoaded();
			} else {
				return 0;
			}
		}
	
		public function getBytesTotal() {
			if(this.loadStarted && super.getBytesTotal()>0) {
				return super.getBytesTotal();
			} else if(this.initialbytes!=0) {
				return this.initialbytes;
			} else {
				return undefined;
			}
		}
	
	}

}