package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import game.components.DisplayContainerRenderer;
   import img.arrows.ChechpointArrowImg;
   
   public class ArrowsComponent extends DisplayContainerRenderer
   {
      
      protected var i:int;
      
      public var hor:Boolean = false;
      
      public function ArrowsComponent()
      {
         super();
         this.i = 0;
         container.visible = false;
         container.mouseChildren = false;
         container.mouseEnabled = false;
      }
      
      public static function show() : void
      {
         var _loc1_:ArrowsComponent = PBE.lookupComponentByName("Rocket","arrows") as ArrowsComponent;
         if(_loc1_)
         {
            _loc1_.alpha = 1;
         }
      }
      
      public static function hide() : void
      {
         var _loc1_:ArrowsComponent = PBE.lookupComponentByName("Rocket","arrows") as ArrowsComponent;
         if(_loc1_)
         {
            _loc1_.alpha = 0;
         }
      }
      
      public function addArrow() : void
      {
         container.addChild(new ChechpointArrowImg());
      }
      
      public function removeArrow() : void
      {
         container.removeChildAt(0);
      }
      
      public function resetArrows() : void
      {
         this.i = 0;
      }
      
      public function positionArrow(param1:Number, param2:Number) : void
      {
         var _loc3_:ChechpointArrowImg = null;
         if(!container.visible)
         {
            return;
         }
         var _loc4_:DisplayObjectContainer = container;
         if(_loc4_.numChildren > this.i)
         {
            _loc3_ = ChechpointArrowImg(_loc4_.getChildAt(this.i));
            _loc3_.visible = true;
         }
         else
         {
            _loc3_ = new ChechpointArrowImg();
            _loc4_.addChild(_loc3_);
         }
         if(this.hor)
         {
            _loc3_.rotation = 0;
         }
         else
         {
            _loc3_.rotation = param1;
         }
         param2 = Math.floor(param2 / 20) / 10;
         if(param2 % 1 == 0)
         {
            _loc3_.dist.txt.text = String(param2) + ".0k";
         }
         else
         {
            _loc3_.dist.txt.text = String(param2) + "k";
         }
         ++this.i;
      }
      
      public function hideArrow() : void
      {
         var _loc1_:DisplayObject = null;
         var _loc2_:DisplayObjectContainer = container;
         if(_loc2_.numChildren < this.i + 1)
         {
            _loc1_ = _loc2_.getChildAt(this.i);
         }
         else
         {
            _loc1_ = new ChechpointArrowImg();
            _loc2_.addChild(_loc1_);
         }
         _loc1_.visible = false;
         ++this.i;
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:DisplayObjectContainer = container;
         while(_loc1_.numChildren > 0)
         {
            _loc1_.removeChildAt(0);
         }
         super.onRemove();
      }
   }
}

