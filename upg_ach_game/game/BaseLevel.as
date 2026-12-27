package upg_ach_game.game
{
   public class BaseLevel
   {
      
      public var levelNum:int;
      
      protected var _count:int;
      
      public function BaseLevel(param1:int = 1)
      {
         super();
         this.levelNum = param1;
         this._count = 30;
      }
      
      public function update() : Boolean
      {
         --this._count;
         if(this._count > 0)
         {
            return true;
         }
         return false;
      }
      
      public function destroy() : void
      {
      }
   }
}

