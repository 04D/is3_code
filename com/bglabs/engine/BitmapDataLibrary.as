package com.bglabs.engine
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class BitmapDataLibrary
   {
      
      private static var _instance:BitmapDataLibrary;
      
      protected var _bitmaps:Dictionary;
      
      public function BitmapDataLibrary()
      {
         super();
         this._bitmaps = new Dictionary();
      }
      
      public static function get instance() : BitmapDataLibrary
      {
         if(!_instance)
         {
            _instance = new BitmapDataLibrary();
         }
         return _instance;
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         return new Bitmap(this.getBtimapData(param1));
      }
      
      public function getBtimapData(param1:String) : BitmapData
      {
         if(this._bitmaps[param1] == null)
         {
            this._createBitmap(param1);
         }
         return this._bitmaps[param1];
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._bitmaps)
         {
            this.deleteBtimap(_loc1_);
         }
      }
      
      public function deleteBtimap(param1:String) : void
      {
         if(this._bitmaps[param1] != null)
         {
            BitmapData(this._bitmaps[param1]).dispose();
            this._bitmaps[param1] = null;
            delete this._bitmaps[param1];
         }
      }
      
      protected function _createBitmap(param1:String) : void
      {
         var _loc2_:Class = Class(getDefinitionByName(param1));
         this._bitmaps[param1] = new _loc2_();
      }
   }
}

