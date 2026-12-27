package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import game.components.EngineComponent;
   
   public class BuffData
   {
      
      public static const SPEED_BUFF:String = "spBuff";
      
      public static const SPEED_DEBUFF:String = "spDebuff";
      
      public static const VSPEED_BUFF:String = "spUpBuff";
      
      public static const BTN_SPEED_BUFF:String = "btnSpUpBuff";
      
      public var power:Number;
      
      public var count:int;
      
      public var type:String;
      
      public function BuffData(param1:Number, param2:int, param3:String)
      {
         super();
         this.power = param1;
         this.count = param2;
         this.type = param3;
      }
      
      public function applyBuff() : void
      {
         var _loc1_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc1_)
         {
            _loc1_.power += this.power;
            if(this.type == VSPEED_BUFF)
            {
               _loc1_.changeFuelBuffCount(1);
            }
         }
      }
      
      public function removeBuff() : void
      {
         var _loc1_:EngineComponent = PBE.lookupComponentByName("Rocket","Engine") as EngineComponent;
         if(_loc1_)
         {
            _loc1_.power -= this.power;
            if(this.type == VSPEED_BUFF)
            {
               _loc1_.changeFuelBuffCount(-1);
            }
         }
      }
   }
}

