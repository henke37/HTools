package HTools.IRC {
	
	import HTools.IRC.*;
	
	public class User extends Sender {
		public var ident:String;
		public var longName:String;
		public var host:String;
		
		function User(name_p:String,ident_p:String="",host_p:String="",longName_p:String="") {
			super(name_p);
			ident=ident_p;
			host=host_p;
			longName=longName_p;
		}
	}
}