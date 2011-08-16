package HTools.IRC.Events {
	import HTools.IRC.*;
	
	public class ChanMessage extends _privmsg {
		function ChanMessage(target:Sender,source:Sender,message:String) {
			super("chanmessage",target,source,message);
		}
	}
}