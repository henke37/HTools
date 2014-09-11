package HTools.AssetMan {
	
	import flash.display.*;
	
	public class SWFChecksum extends Checksum {
		
		private var info:LoaderInfo;

		public function SWFChecksum(name:String,info:LoaderInfo) {
			this.name=name;
			this.info=info;
		}
		
		public override function load():void {
			buffer=info.bytes;
			super.load();
		}

	}
	
}
