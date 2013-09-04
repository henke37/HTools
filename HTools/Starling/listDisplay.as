package HTools.Starling {
	import starling.display.*;
	
	import flash.utils.*;
	
	public function listDisplay(obj:DisplayObject):XML {
		if(!obj) return <null/>;
		var className:String=getQualifiedClassName(obj);
		className=className.replace(/::/g,".");
		
		var out:XML=<{className}
			x={obj.x}
			y={obj.y}
			scaleX={obj.scaleX}
			scaleY={obj.scaleY}
			visible={obj.visible?"True":"False"}
			alpha={obj.alpha}
		/>;
		
		var list:DisplayObjectContainer=obj as DisplayObjectContainer;
		if(list) {
			for(var i:uint=0;i<list.numChildren;++i) {
				var subObj:DisplayObject=list.getChildAt(i);
				out.appendChild(listDisplay(subObj));
			}
			
			var spr:Sprite=obj as Sprite;
			if(spr && spr.clipRect) {
				out.prependChild(<clipRect x={spr.clipRect.x} y={spr.clipRect.y} width={spr.clipRect.width} height={spr.clipRect.height} />);
			}
			
		}
		
		return out;
	}
}