package HTools {
	
	import flash.geom.*;
	import flash.display.*;
	
	public function applyRect(rect:Rectangle,o:DisplayObject):void {
		o.x=rect.x;
		o.width=rect.width;
		o.y=rect.y;
		o.height=rect.height;
	}
}