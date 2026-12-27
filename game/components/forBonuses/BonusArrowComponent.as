package game.components.forBonuses
{
   import com.pblabs.engine.PBE;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.DisplayContainerRenderer;
   
   public class BonusArrowComponent extends DisplayContainerRenderer
   {
      
      public var arrow:MovieClip;
      
      public function BonusArrowComponent()
      {
         super();
      }
      
      override public function onFrame(param1:Number) : void
      {
         super.onFrame(param1);
         var _loc2_:Point = position;
         var _loc3_:Rectangle = PBE.scene.sceneViewBounds;
         this.arrow.x = _loc3_.x + _loc3_.width - _loc2_.x - 44 / PBE.scene.zoom;
         if(this.arrow.x < 0)
         {
            this.arrow.visible = true;
            this.arrow.gotoAndStop(Math.floor(25 * Math.abs(this.arrow.x / 1000)));
         }
         else
         {
            this.arrow.visible = false;
         }
      }
   }
}

