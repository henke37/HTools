package HTools.Starling {
	
	import starling.display.*;
	import starling.textures.*;
	
	import flash.display.*;
	import flash.geom.*;
	
	/**
	Utility class that draws frames from one or more MovieClips to a BitmapData
	and then uploads it as a texture*/
	
	public class AtlasGen {
		
		/** The BitmapData where the frames are drawn before upload. */
		public var bmd:BitmapData;
		public var masterTexture:Texture;
		
		/** The DisplayObject that is being drawn*/
		private var _source:flash.display.DisplayObject;
		
		private var sourceHolder:flash.display.Sprite;
		
		private var startFrame:uint;
		
		private var totalBounds:Rectangle;
		
		public var scaleFactor:Number=1;
		private var padding:Number=1;
		
		private var frames:Vector.<FrameEntry>;
		
		private var lastX:Number=0;
		private var lastY:Number=0;
		private var lineHeight:Number=0;
		
		/** Callback for capturing per frame data. */
		public var rasterHook:Function;

		/** Creates a new atlas generator.
		@param width The width of the drawing surface
		@param height The height of the drawing surface */
		public function AtlasGen(width:uint,height:uint) {
			
			frames=new Vector.<FrameEntry>();
			
			sourceHolder=new flash.display.Sprite();
			
			bmd=new BitmapData(width,height,true,0x00000000);
			totalBounds=new Rectangle(0,0,width,height);
		}
		
		/** Draws all the frames of a MovieClip to the BitmapData.
		@param mc The MovieClip to draw
		@return The ImageSequence to display the drawn data
		*/
		public function drawMC(mc:flash.display.MovieClip,smoothing:String="linear"):ImageSequence {
			startDrawingMovieClip(mc);
			
			while(!tick()) {}
			
			const seq:ImageSequence=finishDrawingMovieClip(smoothing);
			
			seq.loadLabels(mc.currentLabels);
			
			return seq;
		}
		
		/** Begins drawing a MovieClip
		@param mc The MovieClip to draw */
		public function startDrawingMovieClip(mc:flash.display.MovieClip):void {
			source=mc;
			
			startFrame=frames.length;
		}
		
		/** Finishes drawing a MovieClip
		@return The resulting ImageSequence */
		public function finishDrawingMovieClip(smoothing:String="linear"):ImageSequence {
			const endFrame:uint=length;
			
			const seq:ImageSequence=buildSeq(startFrame,endFrame);
			seq.smoothing=smoothing;
			return seq;
		}
		
		/** Draws one frame of a MovieClip
		@return True if there are no more frames to draw */
		public function tick():Boolean {
			var mc:flash.display.MovieClip=_source as flash.display.MovieClip;

			var frameEnt:FrameEntry;
			
			if("dupFrame" in mc && mc.dupFrame!=0) {
				frameEnt=frames[mc.dupFrame-1+startFrame];
				
				frames.push(frameEnt);
				
				mc.dupFrame=0;//autoreset the dupFrame flag
			} else {			
				frameEnt=drawFrame();
				if(Boolean(rasterHook)) rasterHook(frameEnt);
			}
			
			var hasMoreFrames:Boolean=false;
			if(mc) {
				hasMoreFrames=mc.currentFrame<mc.totalFrames;
				if(hasMoreFrames) {
					mc.nextFrame();
				}
			}
			
			return !hasMoreFrames;
		}
		
		/** Draws a single frame to the BitmapData */
		public function drawFrame():FrameEntry {
			sourceHolder.scaleX=scaleFactor;
			sourceHolder.scaleY=scaleFactor;
			
			var currFrameRect:Rectangle=findSourceBounds(_source);
			currFrameRect.top==Math.floor(currFrameRect.top);
			currFrameRect.left==Math.floor(currFrameRect.left);
			currFrameRect.right=Math.ceil(currFrameRect.right);
			currFrameRect.bottom=Math.ceil(currFrameRect.bottom);
			//trace("currFrameRect",currFrameRect);
			
			var frameRect:Rectangle=currFrameRect.clone();
			frameRect.offset(-currFrameRect.left,-currFrameRect.top);/*
			frameRect.x*=scaleFactor;
			frameRect.y*=scaleFactor;
			frameRect.width*=scaleFactor;
			frameRect.height*=scaleFactor;*/
			frameRect.inflate(padding,padding);

			frameRect=fitFrameRect(frameRect);
			
			var drawM:Matrix=new Matrix();
			drawM.translate(-currFrameRect.x,-currFrameRect.y);
			drawM.scale(scaleFactor,scaleFactor);
			drawM.translate(frameRect.x,frameRect.y);
			
			bmd.draw(_source,drawM,null,null,frameRect);
			
			var frameEnt:FrameEntry=new FrameEntry();
			frameEnt.rect=frameRect;
			frameEnt.xOffset=currFrameRect.left;
			frameEnt.yOffset=currFrameRect.top;
			
			frames.push(frameEnt);
			
			return frameEnt;
		}
		
		private function findSourceBounds(s:flash.display.DisplayObject):Rectangle {
			var cont:flash.display.DisplayObjectContainer= s as flash.display.DisplayObjectContainer;
			if(!cont) {
				return s.getBounds(sourceHolder);
			}
			var bounds:Rectangle=new Rectangle();
			for(var i:uint=0;i<cont.numChildren;++i) {
				var subObj:flash.display.DisplayObject=cont.getChildAt(i);
				if(!subObj.visible) continue;
				var subBounds:Rectangle=subObj.getBounds(sourceHolder);
				bounds=bounds.union(subBounds);
			}
			return bounds;
		}
		
		private function fitFrameRect(frameRect:Rectangle):Rectangle {
			frameRect.x=lastX;
			frameRect.y=lastY;
			
			if(!totalBounds.containsRect(frameRect)) {
				lastY+=lineHeight;
				lineHeight=0;
				lastX=0;
				
				frameRect.x=lastX;
				frameRect.y=lastY;
			}
			
			lineHeight=Math.max(frameRect.height,lineHeight);
			lastX+=frameRect.width;
			
			//trace("frameRect",frameRect);
			
			if(!totalBounds.containsRect(frameRect)) throw new RangeError("Framerect out of bounds!");
			
			return frameRect;
		}
		
		/** Readies the drawn content for use in starling. Must be called before displaying the drawn content. */
		public function buildStarling(mipMaps:Boolean=false,format:String="bgra"):void {
			masterTexture=Texture.fromBitmapData(bmd,mipMaps,false,1,format);
			buildSubTextures();
		}
		
		/** Builds an image sequence to show a range of frames.
		@param startFrame The first frame to show
		@param endFrame The last frame to show
		@return The ImageSequence to show the frames */
		public function buildSeq(startFrame:uint,endFrame:uint):ImageSequence {
			var frameSet:Vector.<FrameEntry>=frames.slice(startFrame,endFrame);
			var seq:ImageSequence=new ImageSequence(frameSet,invScaleFactor);
			
			return seq;
		}
		
		/** The number of drawn frames */
		public function get length():uint { return frames.length; }
		
		private function buildSubTextures():void {
			
			const frameC:uint=frames.length;
			for(var i:uint=0;i<frameC;++i) {
				var frame:FrameEntry=frames[i];
				if(frame.tex) continue;//already added to the texture, skip ahead and save space
				
				var region:Rectangle=frame.rect;
				var unpadded:Rectangle=region.clone();
				unpadded.inflate(-padding,-padding);
				
				if(region.x<0 || region.y<0) throw new Error("Framerect out of bounds!");
				
				frame.tex=Texture.fromTexture(masterTexture,unpadded);
			}
		}
		
		private function get invScaleFactor():Number { return 1/scaleFactor; }
		
		/** The DisplayObject that is being drawn*/
		public function set source(s:flash.display.DisplayObject):void {
			_source=s;
			sourceHolder.addChild(s);
		}

	}
	
}
