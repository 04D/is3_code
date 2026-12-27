package com.bglabs.data
{
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   
   public class UserData
   {
      
      private static var _instance:UserData;
      
      private var _sharedObject:SharedObject;
      
      private var _dict:Object;
      
      private var _autoSave:Boolean;
      
      private var _isFirst:Boolean = false;
      
      public function UserData()
      {
         super();
         this._autoSave = false;
         this._dict = new Dictionary();
      }
      
      public static function get instance() : UserData
      {
         if(!_instance)
         {
            _instance = new UserData();
         }
         return _instance;
      }
      
      public function loadLocal(param1:String) : Boolean
      {
         this._sharedObject = SharedObject.getLocal(param1);
         if(this._sharedObject.size == 0)
         {
            this._isFirst = true;
            this._dict = new Object();
            this._sharedObject.data.dictionary = this._dict;
            this._sharedObject.close();
            return false;
         }
         if(this._sharedObject.data.dictionary as Object)
         {
            this._dict = this._sharedObject.data.dictionary as Object;
         }
         else
         {
            this._isFirst = true;
            this._dict = new Object();
            this._sharedObject.data.dictionary = this._dict;
         }
         this._sharedObject.close();
         return true;
      }
      
      public function save() : void
      {
         if(this._sharedObject)
         {
            this._sharedObject.data.dictionary = null;
            this._sharedObject.data.dictionary = this._dict;
            this._sharedObject.flush();
         }
      }
      
      public function clear() : void
      {
         if(this._sharedObject)
         {
            this._sharedObject.clear();
            this._isFirst = true;
            this._dict = new Object();
            this._sharedObject.data.dictionary = this._dict;
         }
         this.save();
      }
      
      public function get dataSize() : uint
      {
         if(this._sharedObject)
         {
            return this._sharedObject.size;
         }
         return 0;
      }
      
      public function get autoSave() : Boolean
      {
         return this._autoSave;
      }
      
      public function set autoSave(param1:Boolean) : void
      {
         this._autoSave = param1;
      }
      
      public function get isFirst() : Boolean
      {
         return this._isFirst;
      }
      
      public function setData(param1:String, param2:*) : void
      {
         this._dict[param1] = param2;
         if(this._autoSave)
         {
            this.save();
         }
      }
      
      public function getData(param1:String, param2:* = null) : *
      {
         var _loc3_:* = this._dict[param1];
         if(_loc3_ == undefined && param2 != null)
         {
            _loc3_ = param2;
            this.setData(param1,param2);
         }
         return _loc3_;
      }
   }
}

