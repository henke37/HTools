package HTools {
	public class PathFinderNode {
		var totalCost:Number=0;
		var bestFrom:PathFinderNode=null;
		var x:uint,y:uint;
		var passCost:Number;
		var weight:Number;
		
		function PathFinderNode(o:Object) {
			x=o.x;
			y=o.y;
			weight=o.weight;
		}
	}//end of class PathFinderNode
}