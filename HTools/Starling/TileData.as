package HTools.Starling {
	
	public class TileData {
		
		public var tileId:uint;
		
		public var flipX:Boolean;
		public var flipY:Boolean;

		public function TileData(tileId:uint=0,flipX:Boolean=false,flipY:Boolean=false) {
			this.tileId=tileId;
			this.flipX=flipX;
			this.flipY=flipY;
		}
		
		public function clone():TileData {
			return new TileData(tileId,flipX,flipY);
		}

	}
	
}
