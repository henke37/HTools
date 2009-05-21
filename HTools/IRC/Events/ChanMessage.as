package HTools.IRC.Events {
	
	public class ChanMessage extends _privmsg {
		function ChanMessage(target,source,message) {
			super("chanmessage",target,source,message);
		}
	}
}