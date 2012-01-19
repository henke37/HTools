package HTools.Audio {
	
	import flash.utils.*;
	
	/** Resamples audio from one samplerate to another. */
	public interface Resampler {

		function reset():void;
		function generate(ob:ByteArray,count:uint):uint;

		/** The samplerate of the input signal. */
		function set inputRate(r:uint):void;
		function get inputRate():uint;
		
		/** The samplerate of the output signal. */
		function set outputRate(r:uint):void;
		function get outputRate():uint;
	}
	
}
