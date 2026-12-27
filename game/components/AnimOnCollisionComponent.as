package game.components
{
   import com.bglabs.engine.sound.SoundHandler;
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.forRocket.HPComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import info.unlocks.UnlockKeys;
   import lib.sounds.LightningSnd;
   import settings.GameSettings;
   
   public class AnimOnCollisionComponent extends EntityComponent
   {
      
      protected var power:int;
      
      public function AnimOnCollisionComponent(param1:int = 60)
      {
         super();
         this.power = param1;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      public function onCollision(param1:CollisionEvent) : void
      {
         var _loc3_:MovieClip = null;
         var _loc4_:Box2DSpatialComponent = null;
         var _loc5_:Box2DSpatialComponent = null;
         var _loc6_:EngineComponent = null;
         var _loc7_:Point = null;
         var _loc8_:Point = null;
         var _loc9_:Point = null;
         var _loc10_:SoundHandler = null;
         var _loc11_:HPComponent = null;
         var _loc2_:DisplayObjectRenderer = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
         if(_loc2_)
         {
            _loc3_ = _loc2_.displayObject as MovieClip;
            if(_loc3_)
            {
               if(_loc3_.currentFrame == 1)
               {
                  _loc4_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
                  _loc5_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
                  if(Boolean(_loc4_) && Boolean(_loc5_))
                  {
                     _loc7_ = _loc4_.position;
                     _loc8_ = _loc5_.position;
                     _loc9_ = new Point(_loc7_.x - _loc8_.x,_loc7_.y - _loc8_.y);
                     if(_loc9_.length < GameSettings.SOUNDS_DIST)
                     {
                        _loc10_ = SoundManager.instance.add(new LightningSnd(),SoundManager.SFX);
                        _loc10_.volume = (GameSettings.SOUNDS_DIST - _loc9_.length) / GameSettings.SOUNDS_DIST;
                        _loc10_.soundTransform.pan = (_loc7_.x - _loc8_.x) / GameSettings.SOUNDS_DIST;
                     }
                  }
                  _loc3_.play();
                  if(param1.collidee.owner.name == "Rocket")
                  {
                     _loc6_ = param1.collidee.owner.lookupComponentByName("Engine") as EngineComponent;
                  }
                  else
                  {
                     if(param1.collider.owner.name != "Rocket")
                     {
                        return;
                     }
                     _loc6_ = param1.collider.owner.lookupComponentByName("Engine") as EngineComponent;
                  }
                  if(_loc6_)
                  {
                     _loc11_ = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
                     if(_loc11_)
                     {
                        _loc11_.applyTrueDamage(int(this.power * 0.5 * _loc6_.shock_resist));
                     }
                     _loc6_.turnOffByTimer(this.power);
                     RocketInfo.info.unlocks.unlock(UnlockKeys.UP_SHOCK);
                     RocketInfo.statistic.sendVar(GameStatistic.SHOCK,1);
                  }
               }
            }
         }
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

