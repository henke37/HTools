package HTools {
	import flash.display.*;
	import flash.net.*;
	import flash.events.*;
	import flash.errors.*;
	import flash.utils.*;
	
	import HTools.SingletonSWF_Event;
	
	public class SingletonSWF extends EventDispatcher {
		public var isServer:Boolean=true;
		var conprefix:String;
		
		//client only
		public var ID;
		var serverToClient:LocalConnection;
		
		//server only
		var masterCon:LocalConnection;
		var clients:Array;
		var clientCons:Dictionary;
		
		public function SingletonSWF(conprefix_p:String="singleton") {
			conprefix=conprefix_p;
			
			masterCon=new LocalConnection();
			masterCon.client=this;
			
			try {
				masterCon.connect(conprefix+"_master");
				initServer();
			} catch (e:ArgumentError) {
				isServer=false;
				initClient();
			}
		}
		
		private function initServer() {
			clients=[];
			clientCons=new Dictionary();
			ID=0;
		}
		
		private function initClient() {
			var newID:uint;
			
			serverToClient=new LocalConnection();
			serverToClient.client=this;
			
			for(ID=1;;++ID) {
				try {
					serverToClient.connect(conprefix+"_client"+ID);
				} catch (e:ArgumentError) {
					continue;
				}
				break;
			}
				
			masterCon.send(conprefix+"_master","registerClient",ID);
			
		}
		
		public function dispatch(e:String) {
			dispatchEvent(new SingletonSWF_Event(e));
		}
		
		public function registerClient(newID) {
			var newCon:LocalConnection=new LocalConnection();
			newCon.addEventListener(StatusEvent.STATUS,onStatus,false,0,false);
			clientCons[newCon]=newID;
			clients[newID]={ id: newID, con: newCon };
			
			dispatchEvent(new Event("newclient"));//todo, make a custom event object
		}
		
		private function onStatus(e:StatusEvent) {
			if(e.level=="error") {
				var ID=clientCons[e.currentTarget];
				delete clients[ID];
			}
		}
		
		public function broadcastString(m:String,includeSelf:Boolean=true) {
			remoteBroadcastString(ID+"@"+m);
			if(includeSelf) {
				dispatch(m);
			}
		}
		
		public function remoteBroadcastString(m:String) {
			trace(m);
			var atpos:int=m.indexOf("@");
			var senderID:int=int(m.substr(0,atpos));
			m=m.substr(atpos+1);
			if(isServer) {
				for each(var client in clients) {
					if(senderID==client["id"]) {
						continue;
					}
					try {
						var con:LocalConnection=client["con"] as LocalConnection;
						con.send(
							conprefix+"_client"+client["id"],
							"dispatch",
							m
						);
					} catch (e:Error) {
						delete clients[client["id"]];
					}
				}
				if(senderID!=0) {
					dispatch(m);
				}
			} else {
				masterCon.send(conprefix+"_master","remoteBroadcastString",ID+"@"+m);
			}
		}
				
	}
}