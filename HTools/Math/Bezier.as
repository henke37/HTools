package HTools.Math {
	
	import flash.display.*;
	
	public class Bezier {
		
		public var r:Number;
		private var t:Number;
		
		public var x1:Number,y1:Number; 
		public var x2:Number,y2:Number; 
		public var x3:Number,y3:Number; /*
		public var x4:Number,y4:Number; points 4 and 5 are never used by the users
		public var x5:Number,y5:Number; */
		public var x6:Number,y6:Number;
		
		public function Bezier() {}
		
		public function calcT():void {
			t=1-r;
		}
		
		public function calcRFromFourXPoints():void {
			
			var divisor:Number=x3-2*x2-x1;
			var halfP:Number=2*x2/(divisor*2);
			var q:Number=(x1-x6)/divisor;
			
			var rooted:Number=Math.sqrt(halfP*halfP - q);
			//var r=-halfP +- rooted;
			var r1:Number=-halfP + rooted;
			var r2:Number=-halfP - rooted;
			
			//trace(r1,r2);
			
			if(r2<0 || r2>1) {
				r=r1;
			} else {
				r=r2;
			}
		}
		
		public function calcY6():void {
			calcT();
			y6=y1*t*t+2*y2*r*t+y3*r*r;
		}
		
		public function calcX6():void {
			calcT();
			x6=x1*t*t+2*x2*r*t+x3*r*r;
		}
		
		public function drawCurve(drawCurve:Boolean=true,drawPoints:Boolean=true,drawLines:Boolean=true,drawP6:Boolean=true):Shape {
			var s:Shape=new Shape();
			
			with(s.graphics) {
				lineStyle(1,0x000000,1,false,LineScaleMode.NONE);
				
				if(drawPoints) {
					beginFill(0xFF0000);
					drawCircle(x1,y1,2);
					endFill();
					
					beginFill(0x00FF00);
					drawCircle(x2,y2,2);
					endFill();
					
					beginFill(0x0000FF);
					drawCircle(x3,y3,2);
					endFill();
				}
				
				if(drawP6) {
					beginFill(0xFFFF00);
					drawCircle(x6,y6,2);
					endFill();
				}
				
				if(drawLines) {
					moveTo(x1,y1);
					lineTo(x2,y2);
					lineTo(x3,y3);
				}
				
				if(drawCurve) {
					moveTo(x1,y1);
					curveTo(x2,y2,x3,y3);
				}
				
			}
			
			return s;
		}
	}
}