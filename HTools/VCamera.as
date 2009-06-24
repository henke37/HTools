package HTools {
	import flash.display.*;
	import flash.events.*;
	import flash.geom.*;
	
	public class VCamera extends Sprite {
		
		public function VCamera() {
			addEventListener(Event.ENTER_FRAME,eFrame);
			visible=false;
		}
		
		private function eFrame(e:Event) {
			
			var t:Matrix=transform.matrix.clone();
			t.invert();
			
			parent.transform.matrix=t;
			parent.transform.colorTransform=transform.colorTransform;
			
			parent.blendMode="layer";
			parent.alpha=this.alpha;
			
		}
	}
}