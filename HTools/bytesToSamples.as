package HTools {
	
	public function bytesToSamples(bytes:uint,streo:Boolean):uint {
		if(stereo) {
			return bytes/8;
		} else {
			return bytes/4;
		}
	}
}