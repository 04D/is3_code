package com.bglabs.display
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   
   public class BitmapHolder extends Sprite
   {
      
      private var _bitmap:Bitmap;
      
      public function BitmapHolder(param1:BitmapData = null)
      {
         super();
         this._bitmap = new Bitmap();
         this.bitmapData = param1;
      }
      
      public function set bitmapData(param1:BitmapData) : void
      {
         if(!param1)
         {
            if(this._bitmap.parent)
            {
               removeChild(this._bitmap);
            }
            return;
         }
         this._bitmap.bitmapData = param1;
         this._bitmap.smoothing = true;
         this._bitmap.x = int(-param1.width * 0.5);
         this._bitmap.y = int(-param1.height * 0.5);
         addChild(this._bitmap);
      }
      
      public function get bitmapData() : BitmapData
      {
         return this._bitmap.bitmapData;
      }
   }
}

