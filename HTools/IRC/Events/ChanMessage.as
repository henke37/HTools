package HTools.IRC.Events {
	
	public class ChanMessage extends _privmsg {
		
		public static const CHANNEL_MESSAGE:String="chanmessage";
		
		function ChanMessage(target,source,message) {
			super(CHANNEL_MESSAGE,target,source,message);
		}
	}
}