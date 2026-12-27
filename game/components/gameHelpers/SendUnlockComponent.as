package game.components.gameHelpers
{
   import com.pblabs.engine.entity.EntityComponent;
   import info.RocketInfo;
   
   public class SendUnlockComponent extends EntityComponent
   {
      
      protected var _key:String = "";
      
      protected var _stId:String = "";
      
      protected var _val:Number = 0;
      
      public function SendUnlockComponent(param1:String, param2:String, param3:Number)
      {
         super();
         if(RocketInfo.info.unlocks.isLocked(param1))
         {
            RocketInfo.statistic.addCallback(param2,this._check);
            this._key = param1;
            this._stId = param2;
            this._val = param3;
         }
      }
      
      private function _check(param1:Number) : void
      {
         if(param1 >= this._val)
         {
            RocketInfo.info.unlocks.unlock(this._key);
            RocketInfo.statistic.removeCallback(this._stId,this._check);
            if(owner)
            {
               owner.removeComponent(this);
            }
         }
      }
      
      override protected function onRemove() : void
      {
         RocketInfo.statistic.removeCallback(this._stId,this._check);
      }
      
      public function get isValid() : Boolean
      {
         return this._key.length > 0;
      }
   }
}

