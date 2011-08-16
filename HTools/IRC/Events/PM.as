package HTools.IRC.Events {
	import HTools.IRC.*;
	
	public class PM extends _privmsg {
		function PM(target:Sender,source:Sender,message:String) {
			super("pm",target,source,message);
		}
	}
}