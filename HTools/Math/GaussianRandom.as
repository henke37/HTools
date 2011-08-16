package HTools.Math {
	
	public function GaussianRandom(mean:Number=0,stddev:Number=0.5,samples:uint=10):Number {
		
		var value:Number=0;
		
		for(var i:uint;i<samples;++i) {
			value+=Math.random();
		}
		
		value/=samples;
		value*=stddev;
		value+=mean-1;
		
		return value;
	}
}