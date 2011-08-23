package HTools.Audio {
	
	/** Converts a number of bytes to the number of sample (pairs) it is.
	@return The number of sample (pairs)
	@param bytes The number of bytes
	@param stereo True if the bytes contain stereo sample pairs */
	public function bytesToSamples(bytes:uint,stereo:Boolean):uint {
		if(stereo) {
			return bytes/8;
		} else {
			return bytes/4;
		}
	}
}