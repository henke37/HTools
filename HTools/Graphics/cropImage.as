package HTools.Graphics {
	
	public function cropImage(image:Vector.<int>,oldWidth:uint,oldHeight:uint,newWidth:uint,newHeight:uint,startX:uint,startY:uint):Vector.<int> {
		
		var stopY:uint=startY+newHeight;
		var stopX:uint=startX+newWidth;
		
		if(stopX>oldWidth) throw new ArgumentError("can't read outside of the source picture!");
		if(stopY>oldHeight) throw new ArgumentError("can't read outside of the source picture!");
		
		var o:Vector.<int>=new Vector.<int>();
		o.length=newHeight*newWidth;
		o.fixed=true;
		
		for(var yS:uint=startY,yD:uint=0;yS<stopY;++yS,++yD) {
			for(var xS:uint=startX,xD:uint=0;xS<stopX;++xS, ++xD) {
				var c:int=image[xS+yS*oldWidth];
				o[xD+yD*newWidth];
			}
		}
		
		return o;
	}
}