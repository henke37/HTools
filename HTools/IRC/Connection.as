package HTools.IRC {
	import HTools.LineSocket;
	import HTools.LineSocketEvent;
	import HTools.IRC.*;
	import HTools.IRC.Events.*;
	
	import flash.events.*;
	
	public class Connection extends User {
		
		private var sock:LineSocket;
		
		private var servpass:String;
		
		private var joinedChannels:Object;
		private var channels:Object;
		private var users:Object;
		private var servers:Object;
		
		private var channelAccessPrefixes:Object={"@":"o","+":"v"};
		
		public function Connection(
			host:String,
			port:int,
			nick_p:String,
			ident_p:String="",
			longName_p:String="",
			servpass_p:String=""
		) {
			if(ident_p=="") {
				ident_p=nick_p;
			}
			if(longName_p=="") {
				longName_p=nick_p;
			}
			super(nick_p,ident_p,"localhost",longName_p);
			
			users={nick_p:this};
			joinedChannels={};
			channels={};
			servers={};
			
			servpass=servpass_p;
			ident=ident_p;
			
			sock=new LineSocket(host,port);
			
			sock.addEventListener(Event.CONNECT,onConnect,false,0,false);
			sock.addEventListener(LineSocketEvent.LINESOCKETEVENT,onLine,false,0,false);
			sock.addEventListener(LineSocketEvent.LINESOCKETEVENT,onLine_trace,false,1,false);
			
			sock.connect(host,port);
		}
		
		private function onConnect(e:Event):void {
			if(servpass!="") {
				sendCommand("PASS",[servpass]);
			}
			sendCommand("NICK",[name]);
			sendCommand("USER",[ident,"0","x",longName]);
			
			addEventListener("ircevent_JOIN",onJoin,false,10,false);
			//addEventListener("ircevent_KICK",onKick,false,10,false);
			addEventListener("ircevent_NICK",onNick,false,10,false);
			addEventListener("ircevent_TOPIC",onTopic,false,10,false);
			//addEventListener("ircevent_QUIT",onQuit,false,10,false);
			addEventListener("ircevent_PRIVMSG",onPrivmsg,false,10,false);
			addEventListener("ircevent_PING",onPing,false,10,false);
			addEventListener("ircevent_005",onCapabilities,false,10,false);
			addEventListener("ircevent_353",onNamesEntry,false,10,false);
			addEventListener("ircevent_376",onMotdOver,false,10,false);
		}
		
		public function join(channel:String,password:String=""):void {
			sendCommand("JOIN",[channel,password]);
		}
		
		public function msg(targets_p:Object,message:String):void {
			var targets:String=targetsToString(targets_p);
			sendCommand("PRIVMSG",[targets,message]);
		}
		
		public function notice(targets_p:Object,message:String):void {
			var targets:String=targetsToString(targets_p);
			sendCommand("NOTICE",[targets,message]);
		}
		
		private function targetsToString(targets:Object):String {
			if(targets is String) {
				return String(targets);
			} else if(targets is Array) {
				return (targets as Array).join(",");
			} else {
				throw new ArgumentError("target has to be Array or String");
			}
		}
		
		private function onLine(e:LineSocketEvent):void {
			var prefix;
			var line:String=e.line;
			//trace("\""+line+"\"("+line.length+")");
			var spacePos:int;
			if(line.charAt(0)==":") {
				spacePos=line.indexOf(" ");
				var atPos:int=line.indexOf("@");
				if(atPos!=-1 && atPos<spacePos) {
					//user
					var exclamationPos:int=line.indexOf("!");
					var nick:String=line.substr(1,exclamationPos-1);
					var ident:String=line.substr(exclamationPos+1,atPos-(exclamationPos+1));
					var host:String=line.substr(atPos+1,spacePos-(atPos+1));
					var user:User=getUser(nick);
					user.ident=ident;
					user.host=host;
					prefix=user;
				} else {
					//server
					prefix = getServer(line.substr(1,spacePos-1));
				}
				
				line=line.substr(spacePos+1);
				
			}
			
			spacePos=line.indexOf(" ");
			var command:String=line.substr(0,spacePos);
			line=line.substr(spacePos+1);
			
			var args:Array=[];
			
			for(;;) {
				if(line.charAt(0)==":") {
					args.push(line.substr(1));
					break;
				}
				
				spacePos=line.indexOf(" ");
				if(spacePos==-1) {
					break;
				}
				
				args.push(line.substr(0,spacePos));
				line=line.substr(spacePos+1);
			}
			
			//trace(command,command.length);
			
			dispatchEvent(
				new IRCEvent(prefix,command,args)
			);
				
		}
		
		public function sendCommand(command:String,args:Array):void {
			if(command.indexOf(" ")!=-1) throw new ArgumentError("The command can't contain any spaces!");
			
			var outLine:String=command;
			
			if(args.length>0) {
				var lastArg:String=args.pop();
				
				for each(var arg:String in args) {
					if(arg.indexOf(" ")!=-1) throw new ArgumentError("Only the last argument may contain spaces!");
					outLine+=" ";
					outLine+=arg;
				}
				
				outLine+=" :";
				outLine+=lastArg;
			}
			
			trace ("Out: "+outLine);
			
			sock.sendLine(outLine);
		}
		
		public static function isChannelName(name:String):Boolean {
			//todo, make it listen to what the server says about this
			if(name.charAt(0)=="#" || name.charAt(0)=="&") {
				return true;
			} else {
				return false;
			}
		}
		
		private function getSender(name:String):Sender {
			if(isChannelName(name)) {
				return getChannel(name);
			} else {
				return getUser(name);
			}
		}
		
		public function getChannel(name:String):Channel {
			if(channels[name]) {
				return channels[name];
			} else {
				return channels[name]=new Channel(name);
			}
		}
		
		public function getServer(name:String):Server {
			if(servers[name]) {
				return servers[name];
			} else {
				return servers[name]=new Server(name);
			}
		}
		
		public function getUser(name:String):User {
			if(users[name]) {
				return users[name];
			} else {
				return users[name]=new User(name);
			}
		}
		
		private function onJoin(e:IRCEvent):void {
			var channel:Channel=getChannel(e.args[0]);
			if(e.prefix==this) {
				joinedChannels[channel.name]=channel;
			}
			
			var user:User=User(e.prefix);
			
			channel.users[e.prefix.name]=user;
			dispatchEvent(new Join(user, channel));
		}
		
		private function onPart(e:IRCEvent):void {
			var channel:Channel=getChannel(e.args[0]);
			var user:User=User(e.prefix);
			
			if(user==this) {
				delete joinedChannels[channel.name];
			}
			delete channel.users[user.name];
			dispatchEvent(new Part(user, channel));
		}
		
		private function onNick(e:IRCEvent):void {
			var oldNick:String=e.prefix.name;
			var newNick:String=e.prefix.name=e.args[0];
			
			users[newNick]=e.prefix;
			delete users[oldNick];
			
			for each(var channel:Channel in channels) {
				if(channel.users.hasOwnProperty(oldNick)) {
					channel.users[newNick]=channel.users[oldNick];
					delete channel.users[oldNick];
				}
			}
			
		}
		
		private function onPrivmsg(e:IRCEvent):void {
			var sender:Sender=getSender(e.args[0]);
			var message:String=e.args[1];
			var source=e.prefix;
			
			if(sender is User) {
				dispatchEvent(new PM(sender,source,message));
			} else {
				dispatchEvent(new ChanMessage(sender,source,message));
			}
		}
		
		private function onTopic(e:IRCEvent):void {
			var channel:Channel=getChannel(e.args[0]);
			var topic:String=e.args[1];
			channel.topic=topic;
		}
		
		private function onPing(e:IRCEvent):void {
			sendCommand("PONG",e.args);
		}
		
		private function onLine_trace(e:LineSocketEvent):void {
			trace("In: "+e.line);
		}
		
		private function onCapabilities(e:IRCEvent):void {
			e.args.pop();//last argument is human readable trash
			
			for each(var capabilityRaw:String in e.args) {
				var capability:String;
				var capabilityInfo:String;
				var equalsPos:int=capabilityRaw.indexOf("=");
				if(equalsPos!=-1) {
					capability=capabilityRaw.substr(0,equalsPos);
					capabilityInfo=capabilityRaw.substr(equalsPos+1);
				} else {
					capability=capabilityRaw;
				}
				
				switch(capability) {
					case "PREFIX":
						var endParenPos:int=capabilityInfo.indexOf(")");
						var prefixChars:String=capabilityInfo.substr(endParenPos+1);
						var accessChars:String=capabilityInfo.substr(1,endParenPos-1);
						
						for(var i:uint=0;i<prefixChars.length;++i) {
							channelAccessPrefixes[prefixChars.charAt(i)]=accessChars.charAt(i);
						}
					
					break;
				}
			}
		}
		
		private function onNamesEntry(e:IRCEvent):void {
			var channel=getChannel(e.args[0]);
			
			for each(var user:String in e.args[1].split(" ")) {
				if(channelAccessPrefixes.hasOwnProperty(user.charAt(0))) {
					user=user.substr(1);
				}
				//note: not namesx compatible
				channel.users[user]=getUser(user);
			}
		}
		
		private function onMotdOver(e:Event):void {
			dispatchEvent(new Event("Connected"));
		}
	}
}
				