package HTools.IRC.Events {
	import flash.events.*;
	
	import HTools.IRC.*;
	
	public class _privmsg extends Event {
		public var reciver:Sender;
		public var source:Sender;
		public var message:String;
		function _privmsg(type:String,reciver_p:Sender,source_p:Sender,message_p:String) {
			super(type);
			reciver=reciver_p;
			source=source_p;
			message=message_p;
		}
	}
}