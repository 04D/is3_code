package game.components.forObjects
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.builders.BonusBuilder;
   import game.builders.EffectsBuilder;
   import game.components.EntityDestroyerComponent;
   import game.components.ObstacleEngineComponent;
   import game.components.misc.INamed;
   import img.gui.EnemyHPImg;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.effects.HoopNetMov;
   import lib.effects.RocketExplosionnMov;
   import lib.sounds.ExplosionSnd;
   
   public class UFOHPComponent extends EntityComponent
   {
      
      public static var ufo_dmg_mod:Number;
      
      protected var _maxHP:int;
      
      protected var _hp:int;
      
      protected var _bar:EnemyHPImg;
      
      protected var _explGifts:int;
      
      protected var _explNum:int;
      
      protected var _runSpeed:Number;
      
      protected var _runDelay:int;
      
      public var giftsLeft:int;
      
      public var giftsTypes:Vector.<int> = new Vector.<int>();
      
      public function UFOHPComponent(param1:int, param2:int, param3:int, param4:Array, param5:int, param6:Number, param7:int)
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         super();
         this._hp = this._maxHP = param1 / ufo_dmg_mod;
         this.giftsLeft = param2;
         this._explGifts = param3;
         this._explNum = param5;
         this._runSpeed = param6;
         this._runDelay = param7;
         var _loc8_:int = param2;
         this.giftsTypes.fixed = false;
         this.giftsTypes.length = _loc8_;
         this.giftsTypes.fixed = true;
         var _loc11_:int = int(param4.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc12_ = int(Math.random() * 100);
            _loc10_ = 0;
            while(_loc10_ < _loc11_)
            {
               if(_loc12_ < param4[_loc10_])
               {
                  this.giftsTypes[_loc9_] = _loc10_;
                  break;
               }
               _loc12_ -= param4[_loc10_];
               _loc10_++;
            }
            _loc9_++;
         }
      }
      
      override protected function onAdd() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:MovieClip = null;
         var _loc4_:* = 0;
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         var _loc1_:DisplayObjectRenderer = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
         this._bar = new EnemyHPImg();
         if(_loc1_)
         {
            _loc2_ = _loc1_.displayObject as MovieClip;
            if(_loc2_)
            {
               _loc2_.addChild(this._bar);
               this._bar.y = _loc2_.height * 0.2;
               _loc4_ = int(this.giftsTypes.length - 1);
               while(_loc4_ >= 0)
               {
                  _loc3_ = _loc2_["gift_" + String(_loc4_)] as MovieClip;
                  if(_loc3_)
                  {
                     _loc3_.gotoAndStop(this.giftsTypes[_loc4_] + 1);
                  }
                  _loc4_--;
               }
            }
         }
         this._updateHpBar();
      }
      
      private function _updateHpBar() : void
      {
         if(this._hp == this._maxHP)
         {
            this._bar.visible = false;
         }
         else
         {
            this._bar.visible = true;
         }
         this._bar.gotoAndStop(int(50 * this._hp / this._maxHP));
      }
      
      private function onCollision(param1:CollisionEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Box2DSpatialComponent = null;
         var _loc6_:EntityDestroyerComponent = null;
         var _loc7_:Point = null;
         var _loc8_:int = 0;
         var _loc9_:ObstacleEngineComponent = null;
         var _loc10_:DisplayObjectRenderer = null;
         var _loc11_:MovieClip = null;
         var _loc12_:Box2DSpatialComponent = null;
         var _loc13_:Point = null;
         var _loc2_:INamed = param1.contactPoint.shape1 as INamed;
         if(!_loc2_)
         {
            _loc2_ = param1.contactPoint.shape2 as INamed;
            if(!_loc2_)
            {
               return;
            }
         }
         var _loc3_:Number = param1.contactPoint.velocity.Length();
         _loc4_ = this._hp == this._maxHP;
         this._hp -= _loc3_;
         this._updateHpBar();
         if(this._hp < 0)
         {
            this._hp = 0;
            RocketInfo.statistic.sendVar(GameStatistic.DESTR_UFO,1);
            _loc5_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(_loc5_)
            {
               _loc7_ = _loc5_.position;
               if(_loc4_)
               {
                  EffectsBuilder.createEffect(new HoopNetMov(),new Point(_loc7_.x,_loc7_.y - 20));
               }
               if(this._explNum == 2)
               {
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc7_.x - 35,_loc7_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc7_.x + 35,_loc7_.y));
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,3);
               }
               else if(this._explNum == 3)
               {
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc7_.x - 70,_loc7_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc7_.x + 70,_loc7_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc7_.x,_loc7_.y - 30));
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,3);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,6);
               }
               else
               {
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),_loc5_.position);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
               }
               while(this.giftsLeft > 0)
               {
                  BonusBuilder.instance.createBonus("GiftUFO" + (this.giftsTypes[this.giftsLeft - 1] + 1),new Point(_loc7_.x + 100 - Math.random() * 200,_loc7_.y + 100 - Math.random() * 200));
                  --this.giftsLeft;
               }
               _loc8_ = 0;
               _loc8_ = 0;
               while(_loc8_ < this._explGifts)
               {
                  BonusBuilder.instance.createBonus("GiftUFO1",new Point(_loc7_.x + 100 - Math.random() * 200,_loc7_.y + 100 - Math.random() * 200));
                  _loc8_++;
               }
               _loc8_ = 0;
               while(_loc8_ < this._explGifts * 3)
               {
                  BonusBuilder.instance.createBonus("bns.Money1Img",new Point(_loc7_.x + 100 - Math.random() * 200,_loc7_.y + 100 - Math.random() * 200));
                  _loc8_++;
               }
            }
            _loc6_ = PBE.lookupComponentByName("game","destroyer") as EntityDestroyerComponent;
            _loc6_.addEntity(owner.name);
            owner.removeComponent(this);
         }
         else
         {
            _loc9_ = owner.lookupComponentByName("Engine") as ObstacleEngineComponent;
            if(_loc9_)
            {
               owner.removeComponent(_loc9_);
               owner.addComponent(new UFORunComponent(this._runSpeed,this._runDelay),"run");
               _loc10_ = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
               if(_loc10_)
               {
                  _loc11_ = _loc10_.displayObject as MovieClip;
                  if(_loc11_)
                  {
                     _loc11_.gotoAndStop(2);
                  }
                  _loc12_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
                  if(_loc12_)
                  {
                     _loc13_ = _loc12_.position;
                     EffectsBuilder.createEffect(new HoopNetMov(),new Point(_loc13_.x,_loc13_.y - 20));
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

