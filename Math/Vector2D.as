package HTools.Math {
	public class Vector2D {
		public var angle:Number=0;
		public var length:Number=1;
	
		public function Vector2D(angle:Number=0,length:Number=1):void {
			this.angle=angle;
			this.length=length;
		}
		
		public function get xLength():Number {
			return Math.cos(angle)*length;
		}
		
		public function get yLength():Number {
			return Math.sin(angle)*length;
		}
		
		public function setXYLengths(x:Number=0,y:Number=0):void {
			this.length=Math.sqrt(x*x+y*y);
			this.angle=Math.atan2(y,x);
		}
		
		public function multiply(factor:Number=1):void {
			length=length*factor;
			return;
		}
		
		public function add(x:Vector2D):void {
			setXYLengths(xLength+x.xLength,yLength+x.yLength);
		}
		
		public function sub(x:Vector2D):void {
			setXYLengths(xLength+x.xLength,yLength-x.yLength);
		}
		
		public function unitVector():void {
			length=1;
		}
	}
}