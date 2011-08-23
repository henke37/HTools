package HTools.Audio {
	
	import flash.utils.*;
	
	/** Resamples audio from one samplerate to another. */
	public interface Resampler {

		function reset():void;
		function generate(ob:ByteArray,count:uint):uint;

	}
	
}
