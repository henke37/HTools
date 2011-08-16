package HTools.IRC {
	import flash.events.*;
	
	public class IRCEvent extends Event {
		
		public var command:String;
		public var args:Array;
		public var prefix:Sender;
		
		function IRCEvent(prefix_p:Sender,command_p:String,args_p:Array) {
			prefix=prefix_p;
			command=command_p;
			args=args_p;
			super("ircevent_"+command);
		}
		
		public override function clone():Event {
			return new IRCEvent(prefix,command,args);
		}
	}
}
			