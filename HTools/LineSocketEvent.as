package HTools {
	
	import flash.events.*;
	
	public class LineSocketEvent extends Event {
		public var line:String;
		
		public static const LINESOCKETEVENT:String="linesocketevent";
		public function LineSocketEvent(s:String) {
			super(LINESOCKETEVENT);
			line=s;
		}
		
		public override function clone():Event {
			return new LineSocketEvent(line);
		}
	}
}