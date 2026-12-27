package game.components
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import engineItems.Tools;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.Level;
   import game.builders.RocketBuilder;
   import game.components.forRocket.HPComponent;
   import game.components.gui.UIComponent;
   import game.components.misc.INamed;
   import lib.sounds.HitSnd;
   
   public class GroundDamagingComponent extends EntityComponent
   {
      
      public function GroundDamagingComponent()
      {
         super();
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
      }
      
      private function onCollision(param1:CollisionEvent) : void
      {
         var _loc6_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc2_:INamed = param1.contactPoint.shape1 as INamed;
         if(!_loc2_)
         {
            _loc2_ = param1.contactPoint.shape2 as INamed;
            if(!_loc2_)
            {
               return;
            }
         }
         SoundManager.instance.add(new HitSnd(),SoundManager.SFX);
         var _loc3_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:HPComponent = PBE.lookupComponentByName("Rocket","HP") as HPComponent;
         if(!_loc4_)
         {
            return;
         }
         var _loc5_:Point = _loc3_.linearVelocity;
         if(_loc5_.y > 0)
         {
            _loc5_.x *= 0.2;
            _loc6_ = _loc5_.length / 700 - _loc4_.armor / 100;
            if(_loc6_ <= 0)
            {
               return;
            }
            _loc13_ = Tools.modifyAngle(_loc3_.rotation);
            if(_loc13_ > -5 && _loc13_ < 5)
            {
               _loc6_ *= 0.7;
            }
            else if(_loc13_ > -15 && _loc13_ < 15)
            {
               _loc6_ *= 0.9;
            }
            if(_loc6_ > 0.07)
            {
               _loc6_ -= -0.07;
               if(Level.instance.level == Level.MARS)
               {
                  if(_loc6_ * _loc4_.maxHP >= _loc4_.hp)
                  {
                     _loc4_.applyTrueDamage(_loc4_.hp - 2);
                  }
               }
               else
               {
                  _loc4_.applyTrueDamage(_loc6_ * _loc4_.maxHP);
               }
               var _loc7_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
               if(_loc7_)
               {
                  _loc7_.updateRocketHealth();
               }
               var _loc8_:String = _loc2_.name();
               var _loc9_:MovieClip = RocketBuilder.images[_loc8_];
               RocketBuilder.partsHP[_loc8_] -= _loc6_;
               var _loc10_:int = int(RocketBuilder.partsMaxHP[_loc8_]);
               var _loc11_:int = int(RocketBuilder.partsHP[_loc8_]);
               var _loc12_:int = _loc9_.totalFrames - int(_loc9_.totalFrames * _loc11_ / _loc10_);
               _loc9_.gotoAndStop(_loc12_);
               return;
            }
            return;
         }
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

