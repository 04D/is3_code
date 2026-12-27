package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import game.components.DisplayContainerRenderer;
   import lib.arrows.GravArrowImg;
   import lib.arrows.GravCircleImg;
   
   public class GravArrowsComponent extends DisplayContainerRenderer
   {
      
      protected var i:int;
      
      protected var gravArrows:Vector.<GravArrowInfo>;
      
      public function GravArrowsComponent()
      {
         super();
         this.i = 0;
         var _loc1_:Bitmap = new Bitmap(new GravCircleImg());
         _loc1_.x = -_loc1_.width * 0.5;
         _loc1_.y = -_loc1_.height * 0.5;
         container.addChild(_loc1_);
         this.gravArrows = new Vector.<GravArrowInfo>();
      }
      
      public static function show() : void
      {
         var _loc1_:GravArrowsComponent = PBE.lookupComponentByName("Rocket","gravAr") as GravArrowsComponent;
         if(_loc1_)
         {
            _loc1_.alpha = 1;
         }
      }
      
      public static function hide() : void
      {
         var _loc1_:GravArrowsComponent = PBE.lookupComponentByName("Rocket","gravAr") as GravArrowsComponent;
         if(_loc1_)
         {
            _loc1_.alpha = 0;
         }
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
      }
      
      public function registerInfo(param1:Number, param2:Number, param3:String) : void
      {
         this.gravArrows.push(new GravArrowInfo(param1,param2,param3));
      }
      
      public function addArrow() : void
      {
         container.addChild(new GravArrowImg());
      }
      
      public function removeArrow() : void
      {
         if(container.numChildren > 1)
         {
            container.removeChildAt(1);
         }
      }
      
      override public function onFrame(param1:Number) : void
      {
         super.onFrame(param1);
         PBE.processManager.schedule(0,this,this.positionArrow);
      }
      
      public function positionArrow() : void
      {
         var _loc3_:GravArrowImg = null;
         var _loc1_:int = int(this.gravArrows.length);
         var _loc2_:int = container.numChildren;
         if(_loc2_ > 0)
         {
            if(_loc1_ > 0)
            {
               container.getChildAt(0).visible = true;
            }
            else
            {
               container.getChildAt(0).visible = false;
            }
         }
         this.i = _loc2_;
         while(this.i <= _loc1_)
         {
            this.addArrow();
            ++this.i;
         }
         this.i = 0;
         while(this.i < _loc1_)
         {
            _loc3_ = container.getChildAt(this.i + 1) as GravArrowImg;
            _loc3_.rotation = this.gravArrows[this.i].rot;
            _loc3_.visible = true;
            _loc3_.arrow.gotoAndStop(this.gravArrows[this.i].type);
            _loc3_.arrow.scaleX = this.gravArrows[this.i].scale;
            _loc3_.arrow.scaleY = this.gravArrows[this.i].scale;
            ++this.i;
         }
         this.i = _loc1_;
         while(this.i < _loc2_ - 1)
         {
            _loc3_ = container.getChildAt(this.i + 1) as GravArrowImg;
            _loc3_.visible = false;
            ++this.i;
         }
         this.gravArrows.length = 0;
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:DisplayObjectContainer = container;
         while(_loc1_.numChildren > 1)
         {
            _loc1_.removeChildAt(1);
         }
         this.gravArrows.length = 0;
         super.onRemove();
      }
   }
}

