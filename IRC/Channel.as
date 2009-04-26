package HTools.IRC {
	
	public class Channel extends Sender {
		public var topic:String;
		public var users:Object;
		
		function Channel(name:String) {
			super(name);
			topic="";
			users=[];
		}
	}
}