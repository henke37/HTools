package HTools.Starling {
	import starling.textures.*;
	
	import flash.display3D.*;
	import flash.display3D.textures.*;

	public function getTextureMemmoryConsumption(texture:ConcreteTexture):uint {
		const isRectangleTexture:Boolean=texture.base is RectangleTexture;
		
		var formatScaling:uint;
		switch(texture.format) {
			case Context3DTextureFormat.BGRA:
				formatScaling=4;
			break;
			
			case Context3DTextureFormat.BGR_PACKED:
			case Context3DTextureFormat.BGRA_PACKED:
				formatScaling=2;
			break;
			
			case Context3DTextureFormat.COMPRESSED:
			case Context3DTextureFormat.COMPRESSED_ALPHA:
				throw new Error("Format scaling factor for compressions is unknown!");
			break;
			
			default:
				throw new Error("Unknown texture format!");
			break;
		}
		
		const mipScaling:Number=isRectangleTexture?1:(4/3);
		
		return texture.nativeHeight*texture.nativeWidth*formatScaling*mipScaling;
	}
	
}
