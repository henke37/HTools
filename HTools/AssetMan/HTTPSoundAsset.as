package HTools.AssetMan {
	
	import flash.net.*;
	import flash.media.*;
	import flash.events.*;
	
	public class HTTPSoundAsset extends HTTPBaseAsset {
		
		public var sound:Sound;

		public function HTTPSoundAsset(request:URLRequest) {
			super(request);
		}
		
		public function load():void {
			super.load();
			sound=new Sound();
			sound.addEventListener(Event.COMPLETE,loadComplete);
			sound.load(request);
		}
		
		private function loadComplete(e:Event):void {
			loadCompleted();
		}
		
		public function unload():void {
			sound.close();
			sound=null;
		}

	}
	
}
