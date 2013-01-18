package HTools.Graphics {
	public function HSVToRGB(h:Number,s:Number,v:Number):uint {
			
		h%=Math.PI*2;
		if(h<0) h+=Math.PI*2;
		
		var hPrim:Number=h/(Math.PI*2)*360/60;
		var chroma:Number=v*s;
		var X:Number=chroma*(1-Math.abs(hPrim%2-1));
		
		var r:Number,g:Number,b:Number;
		
		if(hPrim < 1) {
			r=chroma;g=X,b=0;
		} else if(hPrim < 2) {
			r=X;g=chroma;b=0;
		} else if(hPrim < 3) {
			r=0;g=chroma;b=X;
		} else if(hPrim < 4) {
			r=0;g=X;b=chroma;
		} else if(hPrim < 5) {
			r=X;g=0;b=chroma;
		} else {
			r=chroma;g=0;b=X;
		}
		
		var m:Number=v-chroma;
		r+=m;
		g+=m;
		b+=m;
		
		if(r<0)	r=0;
		else if (r>1) r=255;
		else r*=255;
		
		if(g<0)	g=0;
		else if (g>1) g=255;
		else g*=255;
		
		if(b<0)	r=0;
		else if (b>1) b=255;
		else b*=255;
		
		return r<<16 | g<<8 | b; 
	}
}