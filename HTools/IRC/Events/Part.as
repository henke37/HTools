package HTools.IRC.Events {
	import HTools.IRC.*;
	import flash.events.*;
	
	public class Part extends Event {
		public var user:User;
		public var channel:Channel;
		
		public const PART:String="IRC_Part";
		
		public function Part(user_p:User,channel_p:Channel) {
			super(PART);
			user=user_p;
			channel=channel_p;
		}
		
		public override function clone():Event {
			return new Part(user,channel);
		}
	}
}