package HTools.Starling {
	import starling.display.*;
	import flash.geom.Rectangle;

	public class RectFilteredDisplayObjectContainer extends DisplayObjectContainer {
		
		public var filterRectangle=new Rectangle();

		public function RectFilteredDisplayObjectContainer() {
			// constructor code
		}
		
		private static var junkRect:Rectangle=new Rectangle();

		/** @inheritDoc */
		public override function render(support:RenderSupport, parentAlpha:Number): void {
			var alpha:Number = parentAlpha * this.alpha;
			var numChildren:int = mChildren.length;
			var blendMode:String = support.blendMode;

			for(var i: int = 0; i < numChildren; ++i) {
				var child:DisplayObject = mChildren[i];

				if(!child.hasVisibleArea) continue;
				child.getBounds(this,junkRect);
				if(!junkRect.intersects(filterRectangle)) continue;

				var filter:FragmentFilter = child.filter;

				support.pushMatrix();
				support.transformMatrix(child);
				support.blendMode = child.blendMode;

				if(filter) filter.render(child, support, alpha);
				else child.render(support, alpha);

				support.blendMode = blendMode;
				support.popMatrix();

			}
		}

	}

}