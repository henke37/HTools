package HTools.Math.Geom {
	
	public class HLine {
		
		public var left:Number;
		public var right:Number;
		public var y:Number;

		public function HLine(left:Number=NaN,right:Number=NaN,y:Number=NaN) {
			this.left=left;
			this.right=right;
			this.y=y;
		}
		
		public function get width():Number { return right-left; }
		
		public function clone():HLine { return new HLine(left,right,y); }

	}
	
}
