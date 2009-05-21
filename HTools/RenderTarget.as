package HTools {
	import org.papervision3d.view.*;
	import org.papervision3d.cameras.*
	import org.papervision3d.scenes.*;
	import org.papervision3d.core.proto.*;
	
	import flash.display.*;
	public class RenderTarget extends MovieClip {
		private var view;
		public function RenderTarget() {
			var linewidth=2.25;
			var w:Number=width-linewidth;//sub to take into acount the border lines
			var h:Number=height-linewidth;
			view=new BasicView(w,h,false,false,"FRUSTRUMCAMERA3D");
			view.x=w/-2;
			view.y=h/-2;
			addChild(view);
			gotoAndStop("rend");
		}
			
		public function get camera():CameraObject3D {
			return view.camera;
		}
		
		public function set camera(cam:CameraObject3D) {
			view.camera=cam;
		}
		
		public function get scene():Scene3D {
			return view.scene;
		}
		
		public function startRendering():void {
			view.startRendering();
		}
		
		public function stopRendering():void {
			view.stopRendering();
		}
		
		public function singleRender()	{
			return view.singleRender();
		}
		
	}
}
			
			