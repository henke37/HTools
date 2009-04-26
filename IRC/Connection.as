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
		
		private function onConnect(e:Event) {
			if(servpass!="") {
				sendCommand("PASS",[servpass]);
			}
			sendCommand("NICK",[name]);
			sendCommand("USER",[ident,"0","x",longName]);
			
			addEventListener("ircevent_JOIN",onJoin,false,0,false);
			//addEventListener("ircevent_KICK",onKick,false,0,false);
			addEventListener("ircevent_NICK",onNick,false,0,false);
			addEventListener("ircevent_TOPIC",onTopic,false,0,false);
			//addEventListener("ircevent_QUIT",onQuit,false,0,false);
			addEventListener("ircevent_PRIVMSG",onPrivmsg,false,0,false);
			addEventListener("ircevent_PING",onPing,false,0,false);
			addEventListener("ircevent_005",onCapabilities,false,0,false);
			addEventListener("ircevent_353",onNamesEntry,false,0,false);
		}
		
		public function join(channel:String,password:String=""){
			sendCommand("JOIN",[channel,password]);
		}
		
		public function msg(targets_p:Object,message:String) {
			var targets:String=targetsToString(targets_p);
			sendCommand("PRIVMSG",[targets,message]);
		}
		
		public function notice(targets_p:Object,message:String) {
			var targets:String=targetsToString(targets_p);
			sendCommand("NOTICE",[targets,message]);
		}
		
		private function targetsToString(targets:Object) {
			if(targets is String) {
				return targets;
			} else if(targets is Array) {
				return (targets as Array).join(",");
			} else {
				throw new ArgumentError("target has to be Array or String");
			}
		}
		
		public function onLine(e:LineSocketEvent) {
			var prefix;
			var line:String=e.line;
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
			
			dispatchEvent(
				new IRCEvent(prefix,command,args)
			);
				
		}
		
		private function sendCommand(command:String,args:Array) {
			var outLine:String=command;
			
			if(args.length>0) {
				var lastArg=args.pop();
				
				for each(var arg in args) {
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
		
		private function getSender(name:String) {
			if(isChannelName(name)) {
				return getChannel(name);
			} else {
				return getUser(name);
			}
		}
		
		private function getChannel(name:String) {
			if(channels[name]) {
				return channels[name];
			} else {
				return channels[name]=new Channel(name);
			}
		}
		
		private function getServer(name:String) {
			if(servers[name]) {
				return servers[name];
			} else {
				return servers[name]=new Server(name);
			}
		}
		
		private function getUser(name:String) {
			if(users[name]) {
				return users[name];
			} else {
				return users[name]=new User(name);
			}
		}
		
		private function onJoin(e:IRCEvent) {
			var channel:Channel=getChannel(e.args[0]);
			if(e.prefix==this) {
				joinedChannels[channel.name]=channel;
			}
			channel.users[e.prefix.name]=e.prefix;
			dispatchEvent(new Join(e.prefix, channel));
		}
		
		private function onPart(e:IRCEvent) {
			var channel:Channel=getChannel(e.args[0]);
			if(e.prefix==this) {
				delete joinedChannels[channel.name];
			}
			delete channel.users[e.prefix.name];
			dispatchEvent(new Part(e.prefix, channel));
		}
		
		private function onNick(e:IRCEvent) {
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
		
		private function onPrivmsg(e:IRCEvent) {
			var sender:Sender=getSender(e.args[0]);
			var message:String=e.args[1];
			var source=e.prefix;
			
			if(sender is User) {
				dispatchEvent(new PM(sender,source,message));
			} else {
				dispatchEvent(new ChanMessage(sender,source,message));
			}
		}
		
		private function onTopic(e:IRCEvent) {
			var channel:Channel=getChannel(e.args[0]);
			var topic:String=e.args[1];
			channel.topic=topic;
		}
		
		private function onPing(e:IRCEvent) {
			sendCommand("PONG",e.args);
		}
		
		private function onLine_trace(e:LineSocketEvent) {
			trace("In: "+e.line);
		}
		
		private function onCapabilities(e:IRCEvent) {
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
		
		private function onNamesEntry(e:IRCEvent) {
			var channel=getChannel(e.args[0]);
			
			for each(var user:String in e.args[1].split(" ")) {
				if(channelAccessPrefixes.hasOwnProperty(user.charAt(0))) {
					user=user.substr(1);
				}
				//note: not namesx compatible
				channel.users[user]=getUser(user);
			}
		}
					
	}
}
				