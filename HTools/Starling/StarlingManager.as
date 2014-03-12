package HTools.Starling {
	
	import starling.core.*;
	import starling.display.*;
	import starling.events.*;
	
	import flash.events.EventDispatcher;
	import flash.events.Event;
	import flash.display3D.*;
	import flash.display.*;
	import flash.geom.Rectangle;
	
	public class StarlingManager extends flash.events.EventDispatcher {
		
		private var stage:flash.display.Stage;
		
		public var star:Starling;
		
		private var isReady:Boolean;
		private var toCallWhenReady:Vector.<Function>;

		public function StarlingManager(stage:flash.display.Stage) {
			this.stage=stage;
			
			stage.addEventListener(flash.events.Event.RESIZE,fixResizeBug,false,9999);
			
			toCallWhenReady=new Vector.<Function>();
			
			Starling.handleLostContext=true;
			const viewport:Rectangle=new Rectangle(0,0,stage.stageWidth,stage.stageHeight);
			star=new Starling(starling.display.Sprite,stage,viewport,null,Context3DRenderMode.AUTO,Context3DProfile.BASELINE);
			
			star.addEventListener(starling.events.Event.ROOT_CREATED,rootReady);
			
			star.stage.addEventListener(starling.events.ResizeEvent.RESIZE,resized);
		}
		
		private function resized(e:starling.events.ResizeEvent):void {
			star.stage.stageWidth=e.width;
			star.stage.stageHeight=e.height;
			star.viewPort=new Rectangle(0,0,e.width,e.height);
		}
		
		private function fixResizeBug(evt:flash.events.Event):void {
			if(evt.target!=stage) evt.stopImmediatePropagation();
		}
		
		private function rootReady(e:starling.events.Event):void {
			star.stage.stageWidth=stage.stageWidth;
			star.stage.stageHeight=stage.stageHeight;
			
			isReady=true;
			
			
			for each(var callback:Function in toCallWhenReady) {
				callback();
			}
			toCallWhenReady=null;
			

			stage.addEventListener(flash.events.Event.ENTER_FRAME,onEnterFrame);
			stage.addEventListener(flash.events.Event.RENDER,onRender,false,-1000);
			
			dispatchEvent(new flash.events.Event(flash.events.Event.COMPLETE));
		}
		
		private function onEnterFrame(e:flash.events.Event):void {
			stage.invalidate();
		}
		
		private function onRender(e:flash.events.Event):void {
			star.nextFrame();
		}
		
		public function callWhenReady(callback:Function):void {
			if(isReady) {
				callback();
			} else {
				toCallWhenReady.push(callback);
			}
		}
		
		public function get starlingRoot():starling.display.Sprite {
			return starling.display.Sprite(star.root);
		}

	}
	
}
