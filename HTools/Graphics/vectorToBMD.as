package HTools.Graphics {
	
	import flash.display.*;
	
	public function vectorToBMD(data:Vector.<int>,w:uint=8,h:uint=8):BitmapData {
		var bmd:BitmapData=new BitmapData(w,h,false);
		bmd.lock();
		for(var y:uint=0;y<h;++y) {
			for(var x:uint=0;x<w;++x) {
				var c:uint=data[x+y*w];
				c=c | c<<8 | c << 16;
				bmd.setPixel(x,y,c);
			}
		}
		bmd.unlock();
		return bmd;
	}
}