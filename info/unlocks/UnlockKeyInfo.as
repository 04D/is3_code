package info.unlocks
{
   import com.bglabs.data.UserData;
   import info.unlocks.misc.UnlockableData;
   import info.unlocks.misc.UnlockerData;
   
   public class UnlockKeyInfo
   {
      
      public static const STATE_LOCKED:int = 0;
      
      public static const STATE_UNLOCKED:int = 2;
      
      public static const STATE_UNLOCKED_MSG:int = 1;
      
      protected var _key:String;
      
      public var state:int;
      
      protected var unlocker:UnlockerData;
      
      protected var unlockable:UnlockableData;
      
      public function UnlockKeyInfo(param1:String)
      {
         super();
         this._key = param1;
         this.load();
      }
      
      public function isLocked() : Boolean
      {
         return this.state == STATE_LOCKED;
      }
      
      public function unlock() : void
      {
         if(this.state == STATE_LOCKED)
         {
            this.state = STATE_UNLOCKED_MSG;
         }
      }
      
      public function needToShowMessage() : Boolean
      {
         return this.state == STATE_UNLOCKED_MSG;
      }
      
      public function messageShown() : void
      {
         this.state = STATE_UNLOCKED;
      }
      
      public function registerUnlockable(param1:UnlockableData) : void
      {
         this.unlockable = param1;
      }
      
      public function registerUnlocker(param1:UnlockerData) : void
      {
         this.unlocker = param1;
      }
      
      public function getUnlockable() : UnlockableData
      {
         return this.unlockable;
      }
      
      public function getUnlocker() : UnlockerData
      {
         return this.unlocker;
      }
      
      public function load() : void
      {
         this.state = UserData.instance.getData(this._key,STATE_LOCKED);
      }
      
      public function save() : void
      {
         UserData.instance.setData(this._key,this.state);
      }
      
      public function get key() : String
      {
         return this._key;
      }
   }
}

