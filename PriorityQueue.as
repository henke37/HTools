package HTools {
	
	class PriorityQueueEntry {
		var priority:Number;
		var content;
		function PriorityQueueEntry(p:Number,c) {
			priority=p;
			content=c;
		}
		
		static function cmp(a:PriorityQueueEntry,b:PriorityQueueEntry) {
			return a.priority-b.priority;
		}
	}
	
	public class PriorityQueue {
		var queue:Array;
		function PriorityQueue() {
			queue=new Array();
		}
		
		function push(o,priority:Number) {
			queue.push(new PriorityQueueEntry(priority,o));
			queue=queue.sort(PriorityQueueEntry.cmp);
		}
		
		function shift() {
			return shift();
			
		}//end of function shift
		
		function get empty():Boolean {
			return queue.length<1;
		}
	}//end of class
}