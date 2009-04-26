package HTools {
	import flash.events.*;
	
	public class SingletonSWF_Event extends Event {
		public var message:String;
		
		public function SingletonSWF_Event(m:String) {
			super("singletonswfevent",false,false);
			message=m;
		}
		
		override public function clone():Event {
			return new SingletonSWF_Event(message);
		}
	}
}