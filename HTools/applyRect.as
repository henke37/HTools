package HTools {
	
	import flash.geom.*;
	import flash.display.*;
	
	/** Applies a Rectangle to a DisplayObject.
	@param rect The rectangle to apply.
	@param o DisplayObject The object to apply the Rectangle to.*/
	public function applyRect(rect:Rectangle,o:DisplayObject):void {
		o.x=rect.x;
		o.width=rect.width;
		o.y=rect.y;
		o.height=rect.height;
	}
}