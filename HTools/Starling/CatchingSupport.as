package HTools.Starling {
	
	import starling.core.*;
	import starling.display.*;
	import starling.textures.*;
	
	/** Support class for the BulkCatcher class. Don't instantiate it manually. 
	*/
	public class CatchingSupport extends RenderSupport {
		
		var batches:Vector.<QuadBatch>;

		public function CatchingSupport() {
			batches=new Vector.<QuadBatch>();
		}
		
		internal function prepare(support:RenderSupport):void {
			loadIdentity();
			prependMatrix(support.modelViewMatrix);
			
			for each(var batch:QuadBatch in batches) {
				batch.reset();
			}
		}
		
		public override function dispose():void {
			for each(var batch:QuadBatch in batches) {
				batch.dispose();
			}
			super.dispose();
		}
		
		internal function finialize(support:RenderSupport,parentAlpha:Number=1):void {
			for each(var batch:QuadBatch in batches) {
				support.batchQuadBatch(batch,parentAlpha);
			}
		}
		
		public override function batchQuad(quad:Quad, parentAlpha:Number, texture:Texture=null, smoothing:String=null):void {
			for each(var batch:QuadBatch in batches) {
				if(!batch.isStateChange(quad.tinted, parentAlpha, texture, smoothing, blendMode)) {
					batch.addQuad(quad, parentAlpha, texture, smoothing, modelViewMatrix, blendMode);
					return;
				}
			}
			batch=new QuadBatch();
			batch.addQuad(quad, parentAlpha, texture, smoothing, modelViewMatrix, blendMode);
			batches.push(batch);
		}

		
		public override function batchQuadBatch(quadBatch:QuadBatch, parentAlpha:Number):void {
			for each(var batch:QuadBatch in batches) {
				if(!batch.isStateChange(quadBatch.tinted, parentAlpha, quadBatch.texture, quadBatch.smoothing, blendMode)) {
					batch.addQuadBatch(quadBatch, parentAlpha, modelViewMatrix, blendMode);
					return;
				}
			}
			batch=new QuadBatch();
			batch.addQuadBatch(quadBatch, parentAlpha, modelViewMatrix, blendMode);
			batches.push(batch);
		} 

	}
	
}
