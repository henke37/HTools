package HTools.Math {
	
	public function RMSE(data1:Vector.<int>,data2:Vector.<int>):Number {
		var sum:Number=0;
		const len:uint=data1.length;
		
		for(var i:uint=0;i<len;++i) {
			var error:int=data1[i]-data2[i];
			sum+=error*error;
		}
		
		return Math.sqrt(sum/len);
	}
}
