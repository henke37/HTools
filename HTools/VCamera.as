package HTools {
	
/**
 * Henke's VCam v1.0
 *
 * VCam using the flash.geom package.
 *
 * Special Thanks to the authors of the other vcams, I wouldn't have been able to do this without their inspiration.
 *
 * @author Henrik "henke37" Andersson
 * @version 1.0
 * @created 24-June-2009
 *
 * Requirements: Flash CS3+ & Actionscript 3
 */
	
	import flash.display.*;
	import flash.events.*;
	import flash.geom.*;
	
	public class VCamera extends Sprite {
		
		public function VCamera() {
			addEventListener(Event.ADDED,added);
			addEventListener(Event.REMOVED,removed);
			
			visible=false;
		}
		
		private function added(e:Event) {
			if(parent.blendMode==BlendMode.NORMAL) {
				//if there isn't any blendmode set yet,
				//set it as layer so that possible alpha rendering actually looks good
				parent.blendMode="layer";
			}
			addEventListener(Event.ENTER_FRAME,eFrame);
		}
		
		private function removed(e:Event) {
			removeEventListener(Event.ENTER_FRAME,eFrame);
			parent.transform.matrix.identity();
			parent.transform.colorTransform=new ColorTransform();
			parent.alpha=1;
		}
			
		
		private function eFrame(e:Event) {
			
			//set up the movement/rotation data
			//first make a copy so that we don't corrupt the camera position
			var t:Matrix=transform.matrix.clone();
			//then just invert it, leaving us with the exact matrix we need to
			//get the parent into the position the camera should be in
			t.invert();
			
			//do the moving
			parent.transform.matrix=t;
			
			//people want to use these too
			parent.transform.colorTransform=transform.colorTransform;
			parent.filters=filters;
			parent.alpha=this.alpha;
			
		}
	}
}