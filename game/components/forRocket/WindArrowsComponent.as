package game.components.forRocket
{
   import com.pblabs.engine.PBE;
   import game.components.DisplayContainerRenderer;
   import img.arrows.WindArrowImg;
   
   public class WindArrowsComponent extends DisplayContainerRenderer
   {
      
      protected var _arrows:WindArrowImg;
      
      public function WindArrowsComponent()
      {
         super();
         this._arrows = new WindArrowImg();
         this._arrows.stop();
         container.addChild(this._arrows);
         this._arrows.visible = false;
      }
      
      public static function show() : void
      {
         var _loc1_:WindArrowsComponent = PBE.lookupComponentByName("Rocket","windAr") as WindArrowsComponent;
         if(_loc1_)
         {
            _loc1_.show();
         }
      }
      
      public static function hide() : void
      {
         var _loc1_:WindArrowsComponent = PBE.lookupComponentByName("Rocket","windAr") as WindArrowsComponent;
         if(_loc1_)
         {
            _loc1_.hide();
         }
      }
      
      public function updateWind(param1:Number) : void
      {
         if(param1 == 0)
         {
            this._arrows.visible = false;
            return;
         }
         this._arrows.visible = true;
         if(param1 > 0)
         {
            this._arrows.rotation = 0;
         }
         else
         {
            this._arrows.rotation = 180;
         }
         this._arrows.gotoAndStop(int(param1 * 10) + 1);
      }
      
      public function show() : void
      {
         this._arrows.visible = true;
      }
      
      public function hide() : void
      {
         this._arrows.visible = false;
      }
   }
}

