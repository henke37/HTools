package HTools.Starling {
	
	public class AnimatedTile {
		
		public var frames:Vector.<AnimatedTileFrame>;
		public var loopStart:uint;

		public function AnimatedTile() {
			frames=new Vector.<AnimatedTileFrame>();
		}
		
		public function instantiate(tileMap:TileMap,startX:uint,startY:uint,flipX:Boolean=false,flipY:Boolean=false):AnimatedTileInstance {
			var inst:AnimatedTileInstance=new AnimatedTileInstance(this,tileMap,startX,startY,flipX,flipY);
			return inst;
		}

	}
	
}
