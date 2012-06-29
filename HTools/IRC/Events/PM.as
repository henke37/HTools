package HTools.IRC.Events {
	import HTools.IRC.*;
	
	public class PM extends _privmsg {
		
		function PM(target:Sender,source:Sender,message) {
			super("pm",target,source,message);
		}
	}
}