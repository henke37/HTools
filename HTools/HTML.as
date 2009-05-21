package HTools {
	
	//Quick html entitiy encoding class
	// Public domain 2009, by henke37
	
	public class HTML {
		
		public static function encode(s:String):String {
			s=s.replace(/&/g,"&amp;");
			s=s.replace(/</g,"&lt;");
			s=s.replace(/>/g,"&gt;");
			
			return s;
		}
		
		public static function decode(s:String):String {
			s=s.replace(/&amp;/g,"&");
			s=s.replace(/&lt;/g,"<");
			s=s.replace(/&gt;/g,">");
			
			return s;
		}
	}
}