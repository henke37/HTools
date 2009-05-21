package HTools.IRC.Events {
	import HTools.IRC.*;
	import flash.events.*;
	
	public class Join extends Event {
		public var user:User;
		public var channel:Channel;
		
		public const JOIN:String="IRC_Join";
		
		public function Join(user_p:User,channel_p:Channel) {
			super(JOIN);
			user=user_p;
			channel=channel_p;
		}
		
		public override function clone():Event {
			return new Join(user,channel);
		}
	}
}