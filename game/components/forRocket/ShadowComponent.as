package game.components.forRocket
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.DisplayContainerRenderer;
   import lib.RocketShadowImg;
   
   public class ShadowComponent extends DisplayContainerRenderer
   {
      
      protected var shadow:RocketShadowImg;
      
      public function ShadowComponent()
      {
         super();
         this.shadow = new RocketShadowImg();
         container = new Sprite();
         container.addChild(this.shadow);
         this.shadow.visible = false;
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc3_:Point = null;
         var _loc4_:DisplayContainerRenderer = null;
         super.onFrame(param1);
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(_loc2_)
         {
            _loc3_ = _loc2_.position;
            if(_loc3_.y > -500)
            {
               this.shadow.visible = true;
               this.shadow.y = -_loc3_.y + 195;
               _loc4_ = owner.lookupComponentByName("Render") as DisplayContainerRenderer;
               this.shadow.alpha = 1 - this.shadow.y / 500;
               if(_loc4_)
               {
                  this.shadow.width = _loc4_.container.width * 1.2;
               }
            }
            else
            {
               this.shadow.visible = false;
            }
         }
      }
   }
}

