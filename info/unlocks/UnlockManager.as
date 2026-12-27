package info.unlocks
{
   import flash.utils.Dictionary;
   import info.unlocks.misc.UnlockableData;
   import info.unlocks.misc.UnlockerData;
   
   public class UnlockManager
   {
      
      protected var _data:Dictionary;
      
      public function UnlockManager()
      {
         super();
         this._data = new Dictionary();
         this.load();
      }
      
      public function unlockAll() : void
      {
         var _loc1_:UnlockKeyInfo = null;
         for each(_loc1_ in this._data)
         {
            _loc1_.unlock();
            _loc1_.messageShown();
         }
      }
      
      protected function _getInfo(param1:String) : UnlockKeyInfo
      {
         if(!this._data[param1])
         {
            this._data[param1] = new UnlockKeyInfo(param1);
         }
         return UnlockKeyInfo(this._data[param1]);
      }
      
      public function isLocked(param1:String) : Boolean
      {
         return this._getInfo(param1).isLocked();
      }
      
      public function unlock(param1:String) : void
      {
         return this._getInfo(param1).unlock();
      }
      
      public function getMessage() : UnlockKeyInfo
      {
         var _loc1_:UnlockKeyInfo = null;
         for each(_loc1_ in this._data)
         {
            if(_loc1_.needToShowMessage())
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function needToShowMessage(param1:String) : Boolean
      {
         return this._getInfo(param1).needToShowMessage();
      }
      
      public function messageShown(param1:String) : void
      {
         this._getInfo(param1).messageShown();
      }
      
      public function registerUnlockable(param1:String, param2:UnlockableData) : void
      {
         this._getInfo(param1).registerUnlockable(param2);
      }
      
      public function registerUnlocker(param1:String, param2:UnlockerData) : void
      {
         this._getInfo(param1).registerUnlocker(param2);
      }
      
      public function getUnlockable(param1:String) : UnlockableData
      {
         return null;
      }
      
      public function getUnlocker(param1:String) : UnlockerData
      {
         return null;
      }
      
      public function load() : void
      {
         var _loc1_:UnlockKeyInfo = null;
         for each(_loc1_ in this._data)
         {
            _loc1_.load();
         }
      }
      
      public function save() : void
      {
         var _loc1_:UnlockKeyInfo = null;
         for each(_loc1_ in this._data)
         {
            _loc1_.save();
         }
      }
   }
}

