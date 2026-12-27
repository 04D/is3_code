package game.components
{
   import com.bglabs.engine.BitmapDataLibrary;
   import com.pblabs.engine.components.AnimatedComponent;
   import flash.display.Bitmap;
   
   public class AiBgComponent extends AnimatedComponent
   {
      
      protected var _imagesNames:Vector.<String>;
      
      protected var _bitmaps:Vector.<Bitmap>;
      
      protected var _imgHeight:Number;
      
      public var totalHeight:Number;
      
      public function AiBgComponent(param1:Vector.<String>, param2:Number)
      {
         super();
         this._imagesNames = param1;
         this._bitmaps = new Vector.<Bitmap>();
         this._bitmaps.length = this._imagesNames.length;
         this._imgHeight = param2;
         this.totalHeight = 0;
         var _loc3_:int = 0;
         while(_loc3_ < this._imagesNames.length)
         {
            this._bitmaps[_loc3_] = BitmapDataLibrary.instance.getBitmap(this._imagesNames[_loc3_]);
            this._bitmaps[_loc3_].x = -this._bitmaps[_loc3_].width * 0.5;
            this.totalHeight += this._bitmaps[_loc3_].height - 2;
            this._bitmaps[_loc3_].y = -this.totalHeight - this._bitmaps[_loc3_].height * 0.5 + 200;
            _loc3_++;
         }
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         var _loc1_:DisplayContainerRenderer = owner.lookupComponentByName("Img") as DisplayContainerRenderer;
         this.totalHeight = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._imagesNames.length)
         {
            this._bitmaps[_loc2_] = BitmapDataLibrary.instance.getBitmap(this._imagesNames[_loc2_]);
            this._bitmaps[_loc2_].x = -this._bitmaps[_loc2_].width * 0.5;
            this.totalHeight += this._bitmaps[_loc2_].height - 2;
            this._bitmaps[_loc2_].y = -this.totalHeight - this._bitmaps[_loc2_].height * 0.5 + 1100;
            _loc1_.container.addChild(this._bitmaps[_loc2_]);
            _loc2_++;
         }
      }
      
      public function clearBitmaps() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < this._bitmaps.length)
         {
            if(Boolean(this._bitmaps[_loc1_]) && Boolean(this._bitmaps[_loc1_].parent))
            {
               this._bitmaps[_loc1_].parent.removeChild(this._bitmaps[_loc1_]);
            }
            this._bitmaps[_loc1_] = null;
            _loc1_++;
         }
      }
      
      public function changeImages(param1:Vector.<String>, param2:Number) : void
      {
         var _loc3_:Class = null;
         var _loc4_:DisplayContainerRenderer = owner.lookupComponentByName("Img") as DisplayContainerRenderer;
         var _loc5_:int = 0;
         while(_loc5_ < this._bitmaps.length)
         {
            _loc4_.container.addChild(this._bitmaps[_loc5_]);
            _loc5_++;
         }
      }
      
      override public function onFrame(param1:Number) : void
      {
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
         this._imagesNames = null;
         this.clearBitmaps();
         this._bitmaps.length = 0;
         this._bitmaps = null;
      }
   }
}

