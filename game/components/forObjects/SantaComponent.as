package game.components.forObjects
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.builders.BonusBuilder;
   import info.RocketInfo;
   import lib.sounds.ResultsStampSnd;
   import lib.sounds.SantaFallSnd;
   
   public class SantaComponent extends TickedComponent
   {
      
      private var _speed:Number = 100;
      
      private var _isMoving:Boolean = true;
      
      public function SantaComponent()
      {
         super();
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision,false,0,true);
      }
      
      private function onCollision(param1:CollisionEvent) : void
      {
         var _loc2_:SantaSoundComponent = null;
         var _loc3_:DisplayObjectRenderer = null;
         if(Boolean(param1.collidee) && Boolean(param1.collidee.owner.name == "Rocket") || Boolean(param1.collider) && Boolean(param1.collider.owner.name == "Rocket"))
         {
            RocketInfo.info.statictic.sendVar("santa",1);
            owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
            this._isMoving = false;
            SoundManager.instance.add(new ResultsStampSnd(),SoundManager.SFX);
            _loc2_ = owner.lookupComponentByName("Snd") as SantaSoundComponent;
            if(_loc2_)
            {
               owner.removeComponent(_loc2_);
            }
            _loc3_ = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
            if(_loc3_)
            {
               MovieClip(_loc3_.displayObject).gotoAndPlay(2);
            }
            PBE.processManager.schedule(600,this,this.onDie);
         }
      }
      
      private function onDie() : void
      {
         var _loc1_:Box2DSpatialComponent = null;
         var _loc2_:Point = null;
         if(owner)
         {
            SoundManager.instance.add(new SantaFallSnd(),SoundManager.SFX);
            _loc1_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(_loc1_)
            {
               _loc2_ = _loc1_.position;
               _loc1_ = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
               if(_loc1_)
               {
                  if(_loc1_.position.x < _loc2_.x)
                  {
                     _loc2_.x += 50;
                  }
                  else
                  {
                     _loc2_.x -= 50;
                  }
               }
               _loc2_.y += 60;
               BonusBuilder.instance.createBonus("Gift4",_loc2_);
            }
         }
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:Box2DSpatialComponent = null;
         var _loc3_:Point = null;
         var _loc4_:DisplayObjectRenderer = null;
         super.onTick(param1);
         if(!owner)
         {
            return;
         }
         if(this._isMoving)
         {
            _loc2_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(!_loc2_)
            {
               return;
            }
            _loc3_ = _loc2_.linearVelocity;
            _loc3_.y = -this._speed;
            _loc3_.x = 0;
            _loc2_.linearVelocity = _loc3_;
         }
         else
         {
            _loc4_ = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
            if(!_loc4_ || MovieClip(_loc4_.displayObject).currentFrame == MovieClip(_loc4_.displayObject).totalFrames)
            {
               owner.destroy();
            }
         }
      }
   }
}

