package HTools.Starling {
	
	import starling.display.*;
	import starling.core.*;
	
	import flash.geom.*;
	
	/**
	A special DisplayObjectContainer that foregoes proper drawing order in order to 
	gain performance by avoiding switching contexts.
	
	<p><strong>This is highly experimental and will lead to incorrect results if not used extremely carefully!</strong></p>
	*/	
	public class BulkCatcher extends DisplayObjectContainer {
		
		private var catchingSupport:CatchingSupport;

		public function BulkCatcher() {
			catchingSupport=new CatchingSupport();
		}
		
		public override function dispose():void {
			catchingSupport.dispose();
			super.dispose();
		}
		
		public override function render(masterSupport:RenderSupport,parentAlpha:Number):void {
			catchingSupport.prepare(masterSupport);
			super.render(catchingSupport,parentAlpha);
			catchingSupport.finialize(masterSupport,parentAlpha);
		}
		

	}
	
}
