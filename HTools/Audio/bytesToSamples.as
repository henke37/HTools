package HTools.Audio {
	
	public function bytesToSamples(bytes:uint,stereo:Boolean):uint {
		if(stereo) {
			return bytes/8;
		} else {
			return bytes/4;
		}
	}
}