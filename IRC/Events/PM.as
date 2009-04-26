package HTools.IRC.Events {
	
	public class PM extends _privmsg {
		function PM(target,source,message) {
			super("pm",target,source,message);
		}
	}
}