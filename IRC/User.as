package HTools.IRC {
	
	import HTools.IRC.*;
	
	public class User extends Sender {
		var ident:String;
		var longName:String;
		var host:String;
		
		function User(name_p,ident_p="",host_p="",longName_p="") {
			super(name_p);
			ident=ident_p;
			host=host_p;
			longName=longName_p;
		}
	}
}