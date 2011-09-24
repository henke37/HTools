package HTools.Math {
	public function PSNR(data1:Vector.<int>,data2:Vector.<int>):Number {
		return 20* Math.log(255/RMSE(data1,data2))/Math.LN10;
	}
}