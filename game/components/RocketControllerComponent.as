package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import com.pblabs.engine.core.InputKey;
   import com.pblabs.engine.entity.PropertyReference;
   import flash.geom.Point;
   import game.Level;
   import img.game.EngineOffIcon;
   import info.RocketInfo;
   import info.parts.PartStats;
   import screen.GameScreen;
   import settings.GameSettings;
   
   public class RocketControllerComponent extends TickedComponent
   {
      
      public var rotationProperty:PropertyReference;
      
      public var angularVelocityProperty:PropertyReference;
      
      public var canRotate:Number = 0.25;
      
      public var engMark:EngineOffIcon;
      
      public function RocketControllerComponent()
      {
         super();
         if(GameSettings.mouseControll)
         {
            this.engMark = new EngineOffIcon();
            PBE.mainStage.stage.addChild(this.engMark);
         }
         this.canRotate = RocketInfo.info.parts.getStat(PartStats.MANUER);
      }
      
      public function delelteMark() : void
      {
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc6_:GameScreen = null;
         var _loc7_:CameraComponent = null;
         var _loc8_:DisplayContainerRenderer = null;
         var _loc9_:Point = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         super.onTick(param1);
         if(!owner)
         {
            return;
         }
         if(PBE.isKeyDown(InputKey.ESCAPE))
         {
            _loc6_ = PBE.screenManager.getCurrentScreen() as GameScreen;
            if(_loc6_)
            {
               _loc6_.onPauseClick();
            }
         }
         var _loc2_:Box2DSpatialComponent = Box2DSpatialComponent(owner.lookupComponentByName("Spatial"));
         var _loc3_:Number = _loc2_.rotation;
         var _loc4_:Number = _loc2_.angularVelocity;
         if(GameSettings.mouseControll)
         {
            this.engMark.x = PBE.inputManager.mouseX;
            this.engMark.y = PBE.inputManager.mouseY;
            _loc7_ = PBE.lookupComponentByName("Rocket","Camera") as CameraComponent;
            _loc8_ = owner.lookupComponentByName("Render") as DisplayContainerRenderer;
            _loc9_ = _loc8_.container.globalToLocal(new Point(PBE.inputManager.mouseX,PBE.inputManager.mouseY));
            if(_loc9_.length > 50)
            {
               _loc3_ %= 360;
               _loc10_ = 180 * Math.atan2(_loc9_.y,_loc9_.x) / Math.PI + _loc8_.container.rotation + 90;
               if(Math.abs(_loc10_ - _loc3_) > this.canRotate)
               {
                  if(_loc3_ - _loc10_ > 0 && _loc3_ - _loc10_ < 180 || _loc3_ - _loc10_ < -180)
                  {
                     _loc3_ -= this.canRotate;
                  }
                  else
                  {
                     _loc3_ += this.canRotate;
                  }
               }
               else
               {
                  _loc3_ = _loc10_;
               }
            }
         }
         else if(PBE.isKeyDown(InputKey.LEFT) || PBE.isKeyDown(InputKey.A))
         {
            if(Level.instance.level == Level.SPACE)
            {
               _loc3_ -= this.canRotate * 2;
            }
            else
            {
               _loc3_ -= this.canRotate;
            }
         }
         else if(PBE.isKeyDown(InputKey.RIGHT) || PBE.isKeyDown(InputKey.D))
         {
            if(Level.instance.level == Level.SPACE)
            {
               _loc3_ += this.canRotate * 2;
            }
            else
            {
               _loc3_ += this.canRotate;
            }
         }
         if(_loc4_ != 0)
         {
            _loc11_ = 3;
            _loc4_ += _loc4_ > 0 ? -_loc11_ : _loc11_;
            if(Math.abs(_loc3_) < _loc11_)
            {
               _loc4_ = 0;
            }
            _loc2_.angularVelocity = _loc4_;
         }
         var _loc5_:EngineComponent = owner.lookupComponentByName("Engine") as EngineComponent;
         if(_loc5_)
         {
            if(GameSettings.mouseControll)
            {
               if(_loc9_.length > 100)
               {
                  this.engMark.visible = false;
                  _loc5_.controllOn();
               }
               else
               {
                  this.engMark.visible = true;
                  _loc5_.controllOff();
               }
            }
            else if(PBE.isKeyDown(InputKey.DOWN) || PBE.isKeyDown(InputKey.S))
            {
               _loc5_.controllOff();
            }
            else
            {
               _loc5_.controllOn();
            }
         }
         _loc2_.rotation = _loc3_;
      }
   }
}

