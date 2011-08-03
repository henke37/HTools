package HTools {
	
	import fl.core.*;
	import flash.display.*;
	
	public function validateComponents(obj:DisplayObject):void {
		if(!obj) return;
		
		var comp:UIComponent=obj as UIComponent;
		if(comp) {
			comp.validateNow();
			return;
		}
		
		var cont:DisplayObjectContainer=obj as DisplayObjectContainer;
		if(cont) {
			for(var i:uint=0;i<cont.numChildren;++i) {
				validateComponents(cont.getChildAt(i));
			}
		}
	}
}