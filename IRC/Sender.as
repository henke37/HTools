package HTools.IRC {
	
	import flash.events.EventDispatcher;
	
	public class Sender extends EventDispatcher {
		public var name:String;
		
		function Sender(name_p:String) {
			name=name_p;
		}
	}
}