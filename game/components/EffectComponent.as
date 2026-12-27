package game.components
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   
   public class EffectComponent extends AnimatedComponent
   {
      
      public function EffectComponent()
      {
         super();
      }
      
      override public function onFrame(param1:Number) : void
      {
         super.onFrame(param1);
         var _loc2_:DisplayObjectRenderer = owner.lookupComponentByName("render") as DisplayObjectRenderer;
         if(!_loc2_)
         {
            owner.removeComponent(this);
         }
         var _loc3_:MovieClip = _loc2_.displayObject as MovieClip;
         if(!_loc3_)
         {
            owner.removeComponent(this);
         }
         if(_loc3_.currentFrame == _loc3_.totalFrames)
         {
            EntityDestroyerComponent(PBE.nameManager.lookupComponentByName("game","destroyer")).addEntity(owner.name);
            owner.removeComponent(this);
         }
         _loc3_.nextFrame();
      }
   }
}

