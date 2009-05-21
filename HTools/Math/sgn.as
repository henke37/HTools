package HTools.Math {
	public function sgn(x:Number):Number {
		if(x<0) {
			return -1;
		} else if(x>0) {
			return 1;
		} else {
			return 0;
		}
	}
}