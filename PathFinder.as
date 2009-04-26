package HTools {
	import HTools.PriorityQueue;
	import HTools.PathFinderNode;
	
	public class PathFinder {
		private var cells:Array;
		private var openList:PriorityQueue;
		
		var solved:Boolean=false;
		
		public const NOPATH:int=-1;
		public const NOTDONE:int=0;
		public const DONE:int=1;
		
		function PathFinder(startX:uint,startY:uint,goals:Array,ld:Array,teleportCost:int=-1) {
			var ix:uint,iy:uint;
			
			cells=new Array();
			for(iy=0;iy<ld.length;iy++) {
				cells[iy]=new Array();
				for(ix=0;ix<ld[0].length;ix++) {
					cells[iy][ix]=new PathFinderNode(ld[iy][ix]);
				}
			}
		
			openList=new PriorityQueue();
			
			openList.push(cells[startY][startX],0);
			
		}//end of constructor
		
		function tick() {
			if(openlist.empty()) {
				return NOPATH;
			} elseif( solved ) {
				return DONE;
			}
			var cell:PathFinerNode=openlist.shift();
			if(cell.x==goalX && cell.y==goalY) {
				solved=true;
				return DONE;
			}
			
			if(cell.y > 0) {
				if(cell.x > 0) {
					tryToAdd(cell,-1,-1,Math.SQRT2);
				}
				trytoadd(cell,0,-1);
				if(cell.x+1 < cells[0].length) {
					tryToAdd(cell,1,-1,Math.SQRT2);
				}
			}
			
			if(cell.x > 0) {
				tryToAdd(cell,-1,0);
			}
			
			if(cell.x+1 < cells[0].length) {
				tryToAdd(cell,1,0);
			}
			
			if(cell.y+1 < cells.length) {
				if(cell.x > 0) {
					tryToAdd(cell,-1,1,Math.SQRT2);
				}
				trytoadd(cell,0,1);
				if(cell.x+1 < cells[0].length) {
					tryToAdd(cell,1,1,Math.SQRT2);
				}
			}
			
			if(extraPaths[iy][ix]) {
				for each(extraPath in extraPathsList[iy][ix]) {
					tryToAdd(cell,extraPath.xChange,extraPath.yChange,extraPath.movemenetCost);
			
			return NOTDONE;
		}//end of function tick
		
		function tryToAdd(fromCell:PathFinderNode,xChange:uint,yChange:uint,movementCost:Number=1) {
			var x:uint=fromCell.x+xChange;
			var y:uint=fromCell.y+yChange;
			var distanceToGoal:Number=getDistanceToGoal(x,y);
			var cell=cells[y][x];
			if(cell.weight!=-1) {
				var totalcost:Number=cell.weight+fromCell.totalCost+movementCost+distanceToGoal;
				if(cell.totalCost<=totalCost) {
					return;
				}
				cell.bestFrom=fromCell;
				cell.totalCost=totalcost;
				openList.push(cell,cell.totalCost);
			}
			
		}//end of function tryToAdd
		
		function get path() {
			if(!solved) {
				throw new ArgumentException();
			}
			var o:Array=new Array();
			var c:Object=cells[goalY][goalX];
			while(c!=null) {
				o.push({x:c.x,y:c.y});
				c=c.bestFrom;
			}
			return o;
		}//end of funtion get path
		
		function getDistanceToGoal(x:uint,y:uint):Number {
			var closestGoal:PathFinderNode;
			var bestDistance:Number=+Infinity;
			for each (var goal in goals) {
				var xDif:int=goal.x-x;
				var yDif:int=goal.y-y;
				var distance:Number=sqrt(xDif*xDif+yDif*yDif);
				if(distance<bestDistance) {
					closestGoal=goal;
					bestDistance=distance;
				}
			}
			return bestDistance;
		}
	}//end of class PathFiner
	
}//end of package