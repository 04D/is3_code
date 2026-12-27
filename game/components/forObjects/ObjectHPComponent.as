package game.components.forObjects
{
   import com.bglabs.engine.sound.SoundManager;
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.box2D.CollisionEvent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.EntityComponent;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.builders.EffectsBuilder;
   import game.components.EntityDestroyerComponent;
   import game.components.misc.INamed;
   import img.gui.EnemyHPImg;
   import info.GameStatistic;
   import info.RocketInfo;
   import lib.effects.EflImg;
   import lib.effects.RocketExplosionnMov;
   import lib.sounds.ExplosionSnd;
   
   public class ObjectHPComponent extends EntityComponent
   {
      
      public static var ally_dmg_mod:Number;
      
      protected var _maxHP:int;
      
      protected var _hp:int;
      
      protected var _explosionParam:int;
      
      protected var _bar:EnemyHPImg;
      
      public function ObjectHPComponent(param1:int, param2:int)
      {
         super();
         this._hp = this._maxHP = param1 / ally_dmg_mod;
         this._explosionParam = param2;
      }
      
      override protected function onAdd() : void
      {
         var _loc2_:Sprite = null;
         super.onAdd();
         owner.eventDispatcher.addEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         var _loc1_:DisplayObjectRenderer = owner.lookupComponentByName("Render") as DisplayObjectRenderer;
         this._bar = new EnemyHPImg();
         if(_loc1_)
         {
            _loc2_ = _loc1_.displayObject as Sprite;
            if(_loc2_)
            {
               _loc2_.addChild(this._bar);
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
         var _loc4_:Box2DSpatialComponent = null;
         var _loc5_:EntityDestroyerComponent = null;
         var _loc6_:Point = null;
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
         this._hp -= _loc3_;
         this._updateHpBar();
         if(this._hp <= 0)
         {
            this._hp = 0;
            _loc4_ = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
            if(_loc4_)
            {
               RocketInfo.statistic.sendVar(GameStatistic.DESTR_ALLY,1);
               if(this._explosionParam == 2)
               {
                  _loc6_ = _loc4_.position;
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x + 20,_loc6_.y));
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x - 20,_loc6_.y - 10));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc6_.x - 35,_loc6_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc6_.x + 35,_loc6_.y));
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,3);
               }
               else if(this._explosionParam == 3)
               {
                  _loc6_ = _loc4_.position;
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x + 30,_loc6_.y));
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x - 20,_loc6_.y - 20));
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x + 20,_loc6_.y - 10));
                  EffectsBuilder.createEffect(new EflImg(),new Point(_loc6_.x - 40,_loc6_.y + 10));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc6_.x - 70,_loc6_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc6_.x + 70,_loc6_.y));
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),new Point(_loc6_.x,_loc6_.y - 30));
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,3);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX,6);
               }
               else
               {
                  EffectsBuilder.createEffect(new EflImg(),_loc4_.position);
                  EffectsBuilder.createEffect(new RocketExplosionnMov(),_loc4_.position);
                  SoundManager.instance.add(new ExplosionSnd(),SoundManager.SFX);
               }
            }
            _loc5_ = PBE.lookupComponentByName("game","destroyer") as EntityDestroyerComponent;
            _loc5_.addEntity(owner.name);
            owner.removeComponent(this);
         }
      }
      
      override protected function onRemove() : void
      {
         owner.eventDispatcher.removeEventListener(CollisionEvent.COLLISION_EVENT,this.onCollision);
         super.onRemove();
      }
   }
}

