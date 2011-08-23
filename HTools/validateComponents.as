package HTools {
	
	import fl.core.*;
	import flash.display.*;
	
	/** Function to quickly ensure that all flash components have had their layout completed so that they can be properly measured.
	@param obj The object to validate components on. */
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