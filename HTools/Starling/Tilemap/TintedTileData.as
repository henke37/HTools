package HTools.Starling.Tilemap {
	
	/** Data for a tinted tile in a tilemap.
	
	Use tinting to reuse tiles with new looks.
	
	*/
	public class TintedTileData extends TileData {
		
		/** Tint for top left corner */
		public var tint0:uint=0xffffff;
		/** Tint for top right corner */
		public var tint1:uint=0xffffff;
		/** Tint for bottom left corner */
		public var tint2:uint=0xffffff;
		/** Tint for bottom right corner */
		public var tint3:uint=0xffffff;
		
		/** Alpha for top left corner */
		public var alpha0:Number=1;
		/** Alpha for top right corner */
		public var alpha1:Number=1;
		/** Alpha for bottom left corner */
		public var alpha2:Number=1;
		/** Alpha for bottom right corner */
		public var alpha3:Number=1;

		public function TintedTileData(tileId:uint=0,flipX:Boolean=false,flipY:Boolean=false,rotation:uint=0) {
			super(tileId,flipX,flipY,rotation);
		}
		
		/** Creates a duplicate of the TileData instance
		@return The duplicate */
		public override function clone():TileData {
			var o:TintedTileData=new TintedTileData(tileId,flipX,flipY,rotation);
			
			o.tint0=tint0;
			o.tint1=tint1;
			o.tint2=tint2;
			o.tint3=tint3;
			
			o.alpha0=alpha0;
			o.alpha1=alpha1;
			o.alpha2=alpha2;
			o.alpha3=alpha3;
			
			return o;
		}
		
		public override function asTinted():TintedTileData { return this; }

	}
	
}
