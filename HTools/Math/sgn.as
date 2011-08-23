package HTools.Math {
	/** Computes the sign of a number.
	@return The sign of the number.
	@param x The number*/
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