package HTools.Math {
	
	import flash.geom.*;
	/** Utility class that provides various ways to divide Rectangles.*/
	public class RectangleDivider {

		public function RectangleDivider() {
			// constructor code
		}
		
		public static function xSlice(original:Rectangle,ratio:Number):Vector.<Rectangle> {
			var o:Vector.<Rectangle>=new Vector.<Rectangle>();
			o.length=2;
			o.fixed=true;
			o[0]=new Rectangle(original.x,original.y,original.width*ratio,original.height);
			o[1]=new Rectangle(original.x+original.width*ratio,original.y,original.width*(1-ratio),original.height);
			return o;
		}
		
		public static function ySlice(original:Rectangle,ratio:Number):Vector.<Rectangle> {
			var o:Vector.<Rectangle>=new Vector.<Rectangle>();
			o.length=2;
			o.fixed=true;
			o[0]=new Rectangle(original.x,original.y,original.width,original.height*ratio);
			o[1]=new Rectangle(original.x,original.y+original.height*ratio,original.width,original.height*(1-ratio));
			return o;
		}
		
		public static function xDivide(original:Rectangle,ratios:Vector.<Number>):Vector.<Rectangle> {
			var o:Vector.<Rectangle>=new Vector.<Rectangle>();
			var xPos:Number=0;
			for each(var ratio:Number in ratios) {
				o.push(new Rectangle(xPos,original.y,original.width*ratio,original.height));
				xPos+=original.width*ratio;
			}
			o.fixed=true;
			return o;
		}
				
		public static function yDivide(original:Rectangle,ratios:Vector.<Number>):Vector.<Rectangle> {
			var o:Vector.<Rectangle>=new Vector.<Rectangle>();
			var yPos:Number=0;
			for each(var ratio:Number in ratios) {
				o.push(new Rectangle(original.x,yPos,original.width,original.height*ratio));
				yPos+=original.height*ratio;
			}
			o.fixed=true;
			return o;
		}
		
		public static function leftCut(original:Rectangle,ammount:Number):Rectangle {
			var rect:Rectangle=new Rectangle(original.x,original.y,ammount,original.height);
			original.left+=ammount+1;
			return rect;
		}
		
		public static function rightCut(original:Rectangle,ammount:Number):Rectangle {
			var rect:Rectangle=new Rectangle(original.right-ammount,original.y,ammount,original.height);
			original.right-=ammount+1;
			return rect;
		}
		
		public static function bottomCut(original:Rectangle,ammount:Number):Rectangle {
			var rect:Rectangle=new Rectangle(original.left,original.bottom-ammount,original.width,ammount);
			original.bottom-=ammount+1;
			return rect;
		}
		
		public static function topCut(original:Rectangle,ammount:Number):Rectangle {
			var rect:Rectangle=new Rectangle(original.left,original.top,original.width,ammount);
			original.top+=ammount+1;
			return rect;
		}

	}
	
}
