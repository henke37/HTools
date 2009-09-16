package HTools {
	
	public function samplesToBytes(samples:uint,streo:Boolean):uint {
		if(stereo) {
			return samples*8;
		} else {
			return samples*4;
		}
	}
}