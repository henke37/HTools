package HTools {
	
	import flash.utils.*;
	
	public function className(cl:*) {
		var clName:String=getQualifiedClassName(cl);
		var parts:Array=clName.match(/::(.*)/i);
		clName=parts[1];
		return clName;
	}
	
}
