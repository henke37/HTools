package HTools.IRC.Events {
	import flash.events.*;
	
	public class _privmsg extends Event {
		var reciver;
		var source;
		var message;
		function _privmsg(type,reciver_p,source_p,message_p) {
			super(type);
			reciver=reciver_p;
			source=source_p;
			message=message_p;
		}
	}
}