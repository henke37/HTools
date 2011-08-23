package HTools.Audio {
	
	/**Calculates how many bytes are needed to store a number of sample (pairs).
	@param stereo True if the bytes contain stereo sample pairs
	@param samples The number of sample (pairs)
	@return The number of bytes needed*/
	public function samplesToBytes(samples:uint,stereo:Boolean):uint {
		if(stereo) {
			return samples*8;
		} else {
			return samples*4;
		}
	}
}