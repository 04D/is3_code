package game.components.gameHelpers
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import game.Level;
   import game.components.gui.UIComponent;
   import info.GameStatistic;
   import info.RocketInfo;
   import settings.GameSettings;
   import upg_ach_game.BGE;
   
   public class HeightAnsStatisticComponent extends TickedComponent
   {
      
      public var pause:Boolean;
      
      public function HeightAnsStatisticComponent()
      {
         super();
         this.pause = false;
      }
      
      public function stop() : void
      {
         this.pause = true;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc3_:ShowLinesComponent = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:GameStatistic = null;
         var _loc7_:UIComponent = null;
         if(this.pause)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         if(_loc2_)
         {
            _loc3_ = owner.lookupComponentByName("lines") as ShowLinesComponent;
            _loc3_.positionX(_loc2_.position.x);
            _loc4_ = int(-_loc2_.position.y + GameSettings.ROCKET_POSITION_OFFSET_Y);
            _loc5_ = _loc4_ * GameSettings.PX_TO_FT;
            _loc6_ = RocketInfo.statistic;
            _loc6_.sendVar(GameStatistic.HEIGHT,_loc5_);
            if(Level.instance.level == Level.SKY)
            {
               _loc6_.sendVar(GameStatistic.SPEED,-int(_loc2_.linearVelocity.y));
            }
            _loc6_.sendVar(GameStatistic.TIME,1);
            ++_loc6_.realtime;
            _loc7_ = PBE.lookupComponentByName("game","ui") as UIComponent;
            if(_loc7_)
            {
               _loc7_.updateHeight(_loc5_,_loc4_);
            }
            else
            {
               BGE.log("ERROR: UIComponent not found in HeightAnsStatisticComponent.onTick ");
            }
         }
      }
   }
}

