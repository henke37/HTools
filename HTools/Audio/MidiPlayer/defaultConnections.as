package HTools.Audio.MidiPlayer {
	
import HTools.Audio.DLS.Chunks.*;

public function defaultConnections():Vector.<art1ChunkConnection> {
return new <art1ChunkConnection> [
null,//entry zero is null to match DLS table indxeses
//LFO block
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_LFO_FREQ,5,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_LFO_DELAY,0.01,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_LFO,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_ATTENUATION,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_LFO,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PITCH,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_LFO,art1ChunkConnection.SRC_CC1,art1ChunkConnection.DST_ATTENUATION,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_LFO,art1ChunkConnection.SRC_CC1,art1ChunkConnection.DST_PITCH,0,art1ChunkConnection.TRN_NONE),
//EG1
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_ATTACKTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_DECAYTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_SUSTAINLEVEL,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_RELEASETIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYONVELOCITY,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_ATTACKTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYNUMBER,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG1_DECAYTIME,0,art1ChunkConnection.TRN_NONE),
//EG2
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_ATTACKTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_DECAYTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_SUSTAINLEVEL,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_RELEASETIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYONVELOCITY,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_ATTACKTIME,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYNUMBER,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_EG2_DECAYTIME,0,art1ChunkConnection.TRN_NONE),
//Misc
new art1ChunkConnection(art1ChunkConnection.SRC_NONE,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PAN,0,art1ChunkConnection.TRN_NONE),
//Fun stuff
new art1ChunkConnection(art1ChunkConnection.SRC_EG1,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_ATTENUATION,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_EG2,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PITCH,0,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYONVELOCITY,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_ATTENUATION,1,art1ChunkConnection.TRN_CONCAVE),
new art1ChunkConnection(art1ChunkConnection.SRC_PITCHWHEEL,art1ChunkConnection.SRC_RPN0,art1ChunkConnection.DST_PITCH,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_KEYNUMBER,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PITCH,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_CC7,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_ATTENUATION,1,art1ChunkConnection.TRN_CONCAVE),
new art1ChunkConnection(art1ChunkConnection.SRC_CC10,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PAN,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_CC11,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_ATTENUATION,1,art1ChunkConnection.TRN_CONCAVE),
new art1ChunkConnection(art1ChunkConnection.SRC_RPN1,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PITCH,1,art1ChunkConnection.TRN_NONE),
new art1ChunkConnection(art1ChunkConnection.SRC_RPN1,art1ChunkConnection.SRC_NONE,art1ChunkConnection.DST_PITCH,1,art1ChunkConnection.TRN_NONE),
];
}
	
}
