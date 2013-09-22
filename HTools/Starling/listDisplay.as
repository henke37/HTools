package HTools.Starling {
	import starling.core.*;
	import starling.display.*;
	import starling.text.TextField;
	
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
		
		var stg:Stage=obj as Stage;
		if(stg) {
			out.@stageWidth=stg.stageWidth;
			out.@stageHeight=stg.stageHeight;
			out.@color="#"+stg.color.toString(16);
			out.viewport.@width=Starling.current.viewPort.width;
			out.viewport.@height=Starling.current.viewPort.height;
		}
		
		var qd:Quad=obj as Quad;
		if(qd) {
			var img:Image=qd as Image;
			if(img) {
				out.@smoothing=img.smoothing;
			}
			
			out.@color="#"+qd.color.toString(16);
		}
		
		var txt:TextField=obj as TextField;
		if(txt) {
			out.text=txt.text;
			out.font.@name=txt.fontName;
			out.font.@size=txt.fontSize;
			out.@color="#"+txt.color.toString(16);
		}
		
		
		//Keep this last so that all subclasses get to add their contents first.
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