package HTools.Audio {
	
	public function samplesToBytes(samples:uint,stereo:Boolean):uint {
		if(stereo) {
			return samples*8;
		} else {
			return samples*4;
		}
	}
}