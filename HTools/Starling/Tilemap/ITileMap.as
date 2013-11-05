package HTools.Starling.Tilemap {
	
	public interface ITileMap {

		function get width():uint;
		function get height():uint;
		
		function tileAt(x:int,y:int):TileData;
		function setTile(x:int,y:int,tile:TileData):void

	}
	
}
