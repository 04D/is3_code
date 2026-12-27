package upg_ach_game.player.upgrades
{
   import flash.display.DisplayObjectContainer;
   import upg_ach_game.BGE;
   
   public class UpgradeManager
   {
      
      protected var _upgr:Vector.<Upgrade>;
      
      public function UpgradeManager()
      {
         super();
         this._upgr = BGE.constructor.upgradesVector;
         this.load();
      }
      
      public function save() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._upgr.length)
         {
            this._upgr[_loc1_].save();
            _loc1_++;
         }
      }
      
      public function load() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._upgr.length)
         {
            this._upgr[_loc1_].load();
            _loc1_++;
         }
      }
      
      public function activate(param1:DisplayObjectContainer, param2:Function = null) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this._upgr.length)
         {
            this._upgr[_loc3_].activate(param1,param2);
            _loc3_++;
         }
      }
      
      public function deactivate() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._upgr.length)
         {
            this._upgr[_loc1_].deactivate();
            _loc1_++;
         }
      }
      
      public function activateOverOut(param1:Function = null, param2:Function = null) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < this._upgr.length)
         {
            this._upgr[_loc3_].activateOverOut(param1,param2);
            _loc3_++;
         }
      }
      
      public function deactivateOverOut() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._upgr.length)
         {
            this._upgr[_loc1_].deactivateOverOut();
            _loc1_++;
         }
      }
   }
}

