package HTools {
	import flash.events.*;
	import flash.net.*;
	import flash.utils.*;
	import flash.errors.*;
	
	import HTools.LineSocketEvent;
	
	public class LineSocket extends EventDispatcher {
		private var sock:Socket;
		private var readBuf:ByteArray;
		
		public function LineSocket(host:String="",port:int=0) {
			sock=new Socket();
			sock.addEventListener(Event.CLOSE,anyEvent,false,0,false);
			sock.addEventListener(Event.CONNECT,anyEvent,false,0,false);
			sock.addEventListener(IOErrorEvent.IO_ERROR,anyEvent,false,0,false);
			sock.addEventListener(SecurityErrorEvent.SECURITY_ERROR,anyEvent,false,0,false);
			sock.addEventListener(ProgressEvent.SOCKET_DATA,onData,false,0,false);
			
			readBuf=new ByteArray();
			
			if(port!=0) {
				connect(host,port);
			}
		}
		
		private function anyEvent(e:Event):void {
			dispatchEvent(e);
		}
		
		public function connect(host:String,port:int):void {
			sock.connect(host,port);
		}
		
		public function close():void {
			sock.close();
		}
		
		public function sendLine(line:String):void {
			sock.writeUTFBytes(line+"\r\n");
			sock.flush();
		}
		
		private function onData(e:ProgressEvent):void {
			try {
				sock.readBytes(readBuf);
				
				for(var i:uint=1;i<readBuf.length;++i) {
					if(readBuf[i-1]==13 && readBuf[i]==10) {
						dispatchEvent(
							new LineSocketEvent(
								readBuf.readUTFBytes(i).substr(0,-1)
							)
						);
						var newBuf:ByteArray=new ByteArray();
						readBuf.position=i+2;
						readBuf.readBytes(newBuf);
						readBuf.clear();
						readBuf=newBuf;
						i=1;
					}
				}
					
			} catch (excpt:EOFError) {}
		}
	}
}