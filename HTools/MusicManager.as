package HTools.Media {
	
	import flash.net.*;
	import flash.events.*;
	import flash.media.*;
	
	public class MusicManager extends EventDispatcher {
		
		private var musicTracks:Vector.<MusicTrack>;
		private var loadingTracks:Vector.<MusicTrack>;
		private var unloadedTracks:Vector.<MusicTrack>;
		private var maxLoadingTracks:uint;
		
		private var mainTrack:MusicTrack;
		private var fadeOutTrack:MusicTrack;
		
		public function MusicManager():void {
			musicTracks=new Vector.<MusicTrack>;
			loadingTracks=new Vector.<MusicTrack>;
			unloadedTracks=new Vector.<MusicTrack>;
		}
		
		public function addTrack(url:URLRequest,size:uint) {
			var track:MusicTrack=new MusicTrack(url);
			if(loadingTracks.length<maxLoadingTracks) {
				track.startLoad();
				loadingTracks.push(track);
				track.addEventListener(Event.COMPLETE,musicLoaded,false,0,true);
			} else {
				unloadedTracks.push(track);
			}
		}
		
		private function musicLoaded(e:Event) {
			var track:MusicTrack=e.target as MusicTrack;
			loadingTracks.indexOf(track);
			