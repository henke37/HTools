package HTools.Audio {
	
	import flash.utils.*;
	
	public interface Resampler {

		function reset():void;
		function generate(ob:ByteArray,count:uint):uint;

	}
	
}
