package HTools {
	import flash.events.*;
	import flash.net.*;
	import flash.utils.*;
	import flash.errors.*;
	
	import HTools.LineSocketEvent;
	
	public class LineSocket extends EventDispatcher {
		var sock:Socket;
		var readBuf:ByteArray;
		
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
		
		private function anyEvent(e:Event) {
			dispatchEvent(e);
		}
		
		public function connect(host:String,port:int) {
			sock.connect(host,port);
		}
		
		public function sendLine(line:String) {
			sock.writeUTFBytes(line+"\r\n");
			sock.flush();
		}
		
		private function onData(e:ProgressEvent) {
			try {
				sock.readBytes(readBuf);
				
				for(var i:uint=1;i<readBuf.length;++i) {
					if(readBuf[i]==13 && readBuf[i+1]==10) {
						dispatchEvent(
							new LineSocketEvent(
								readBuf.readUTFBytes(i)
							)
						);
						var newBuf=new ByteArray();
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