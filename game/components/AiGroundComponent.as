package game.components
{
   import com.bglabs.engine.BitmapDataLibrary;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import settings.GameSettings;
   
   public class AiGroundComponent extends AnimatedComponent
   {
      
      protected var _bitmapData:BitmapData;
      
      protected var _width:Number;
      
      protected var _bitmapLeft:Bitmap;
      
      protected var _bitmapLeft2:Bitmap;
      
      protected var _bitmapRight:Bitmap;
      
      protected var _bitmapRight2:Bitmap;
      
      public function AiGroundComponent(param1:String)
      {
         super();
         this._bitmapData = BitmapDataLibrary.instance.getBtimapData(param1);
         this._width = this._bitmapData.width;
      }
      
      public function changeBitmap(param1:BitmapData) : void
      {
         this._bitmapData = param1;
         this._bitmapLeft.bitmapData = this._bitmapData;
         this._bitmapLeft2.bitmapData = this._bitmapData;
         this._bitmapRight.bitmapData = this._bitmapData;
         this._bitmapRight2.bitmapData = this._bitmapData;
         this._bitmapLeft.smoothing = true;
         this._bitmapLeft2.smoothing = true;
         this._bitmapRight.smoothing = true;
         this._bitmapRight2.smoothing = true;
      }
      
      public function init() : void
      {
         this._bitmapLeft = new Bitmap(this._bitmapData);
         this._bitmapLeft.x = -this._width;
         this._bitmapLeft.y = -213;
         this._bitmapLeft2 = new Bitmap(this._bitmapData);
         this._bitmapLeft2.x = -this._width * 2;
         this._bitmapLeft2.y = -213;
         this._bitmapRight = new Bitmap(this._bitmapData);
         this._bitmapRight.x = 0;
         this._bitmapRight.y = -213;
         this._bitmapRight2 = new Bitmap(this._bitmapData);
         this._bitmapRight2.x = this._width;
         this._bitmapRight2.y = -213;
         this._bitmapLeft.smoothing = true;
         this._bitmapLeft2.smoothing = true;
         this._bitmapRight.smoothing = true;
         this._bitmapRight2.smoothing = true;
         var _loc1_:DisplayContainerRenderer = owner.lookupComponentByName("Img") as DisplayContainerRenderer;
         _loc1_.container.addChild(this._bitmapLeft);
         _loc1_.container.addChild(this._bitmapLeft2);
         _loc1_.container.addChild(this._bitmapRight);
         _loc1_.container.addChild(this._bitmapRight2);
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc3_:Bitmap = null;
         super.onFrame(param1);
         var _loc2_:Point = PBE.scene.position;
         if(_loc2_.y > GameSettings.SCENE_HEIGHT * 3)
         {
            return;
         }
         _loc2_.x = -_loc2_.x;
         var _loc4_:DisplayContainerRenderer = owner.lookupComponentByName("Img") as DisplayContainerRenderer;
         if(_loc2_.x > this._bitmapRight.x + this._width)
         {
            this._bitmapRight.x += this._width;
            this._bitmapRight2.x += this._width;
            this._bitmapLeft.x += this._width;
            this._bitmapLeft2.x += this._width;
            return;
         }
         if(_loc2_.x < this._bitmapLeft.x)
         {
            this._bitmapLeft.x -= this._width;
            this._bitmapLeft2.x -= this._width;
            this._bitmapRight.x -= this._width;
            this._bitmapRight2.x -= this._width;
            return;
         }
      }
   }
}

