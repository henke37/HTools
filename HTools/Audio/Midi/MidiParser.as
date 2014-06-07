package HTools.Audio.Midi {
	
	import flash.utils.*;
	
	public class MidiParser {
		
		private var client:Object;
		
		public var tickRate:uint;
		
		public static const FORMAT_SINGLE_TRACK:uint=0;
		public static const FORMAT_MULTI_TRACK:uint=1;
		public static const FORMAT_MULTI_SEQUENCE:uint=2;
		
		public var format:uint;
		
		var deltaTime:uint;
		public var currentTick:uint;
		
		public function MidiParser(client:Object) {
			this.client=client;
		}
		
		public function parse(data:ByteArray):void {
			
			for(data.position=0;data.bytesAvailable;data.position=nextChunk) {
				var chunkId:String=data.readUTFBytes(4);
				var chunkLen:uint=data.readUnsignedInt();
				var nextChunk:uint=data.position+chunkLen;
				
				var chunkData:ByteArray=new ByteArray();
				chunkData.writeBytes(data,data.position,chunkLen);
				chunkData.position=0;
				
				switch(chunkId) {
					case "MThd":
						parseHead(chunkData);
					break;
					
					case "MTrk":
						client.trackStart();
						parseTrack(chunkData);
						client.trackEnd();
					break;
					
					default:
						trace("Unknown chunk id " + chunkId);
					break;
				}
			}
		}
		
		private function parseHead(chunkData:ByteArray):void {
			format=chunkData.readUnsignedShort();
			var trackCount:uint=chunkData.readUnsignedShort();
			tickRate=chunkData.readUnsignedShort();
			
			//trace(format, trackCount, tickRate);
		}
		
		private function parseTrack(data:ByteArray):void {

			data.endian=Endian.BIG_ENDIAN;
			
			currentTick=0;
			
			var prevType:uint;
			while(data.bytesAvailable) {
				deltaTime=readVarLen(data);
				var evtType:uint=data.readUnsignedByte();
				
				currentTick+=deltaTime;

				if(!(Boolean(evtType & 0x80))) {
					evtType=prevType;
					data.position--;
				}
				
				var note:uint;
				var velocity:uint;
				
				var channel:uint=evtType&0x0F;
				evtType&=0xF0;
				
				switch(evtType & 0xF0) {
					
					case 0x90://note on
					case 0x80://note off
						note=data.readUnsignedByte();
						velocity=data.readUnsignedByte();
						if(evtType==0x80 || velocity==0) {
							client.noteOff(channel,note,velocity);
						} else {
							client.noteOn(channel,note,velocity);
						}
						//trace(channel,evtType==0x90,note,velocity);
					break;
						
					case 0xA0: //after touch
						note=data.readUnsignedByte();
						velocity=data.readUnsignedByte();
						client.afterTouchNote(channel,note,velocity);
					break;
					
					case 0xB0://controller change
						client.controller(channel,data.readUnsignedByte(),data.readUnsignedByte());
					break;
					
					case 0xC0://program change
						client.programChange(channel,data.readUnsignedByte());
					break;
					
					case 0xD0: //aftertouch
						client.afterTouchChannel(channel,data.readUnsignedByte());
					break;
					
					case 0xE0://pitch bend
						client.pitchBend(channel,data.readUnsignedByte(),data.readUnsignedByte());
					break;

					case 0xF0:
						switch(channel) {
							case 0x0F:
								parseMetaEvent(data);
							break;
							
							case 0x08://clock
							case 0x0A://start seq
							case 0x0B://cont seq
							case 0x0C://stop seq
							break;
							
							default:
								throw new Error("Unknown global event 0xF"+channel.toString(16));
							break;
						}
					break;
					
					
						
					
					default:
						throw new Error("Unknown event type! 0x"+evtType.toString(16));
					break;
				}
				
				prevType=evtType;
			}
		}
		
		private function parseMetaEvent(data:ByteArray):void {
			var type:uint=data.readUnsignedByte();
			
			var len:uint=data.readUnsignedByte();
			
			//trace("Meta event "+type.toString(16));
			
			switch(type) {
				
				case 0x00:
					var seqNr:uint=data.readUnsignedShort();
				break;

				case 0x01: //text
				case 0x02: //copyright
				case 0x03: //track name
				case 0x04: //instrument
				case 0x05: //lyrics
				case 0x06: //marker
				case 0x07: //cuepoint
					var text:String=data.readUTFBytes(len);
					//trace(type, text);
					client.textEvent(type,text);
				break;
				
				case 0x20://channel on
				case 0x21://port on
					data.position++;
				break;
				
				case 0x2f://End of track
					client.endOfTrack();
				break;
				
				case 0x51://tempo
					var tempo:uint=read3ByteInt(data);
					client.tempo(tempo);
					//trace("Tempo: "+tempo,60000000/tempo);
				break;
				
				case 0x54: //SMTPE time
					data.position+=len;
				break;
				
				case 0x58://time signature
					var numerator:uint=data.readUnsignedByte();
					var denumerator:uint=1<<data.readUnsignedByte();
					var metClickTicks:uint=data.readUnsignedByte();
					var notesTo:uint=data.readUnsignedByte();
				break;
				
				case 0x59://key signature
					data.position+=2;
				break;
				
				case 0x7F://SYSEx
					data.position+=len;
				break;
				
				default:
					throw new Error("Unknown meta event type 0x"+type.toString(16));
				break;
			}
		}
		
		private static function readVarLen(data:ByteArray):uint {
			var value:uint=0;
			do {
				var byte:uint=data.readUnsignedByte();
				
				value<<=7;
				value|=byte&0x7F;
			} while(byte & 0x80);
			return value;
		}
		
		private static function read3ByteInt(data:ByteArray):uint {
			var value:uint=data.readUnsignedByte()<<16;
			value+=data.readUnsignedByte()<<8;
			value+=data.readUnsignedByte();
			return value;
		}

	}
	
}
