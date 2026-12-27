package game.components.temporary
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import flash.display.DisplayObject;
   
   public class LoadingComponent extends TickedComponent
   {
      
      protected var count:int;
      
      public function LoadingComponent()
      {
         super();
         this.count = 0;
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:DisplayObject = null;
         super.onTick(param1);
         ++this.count;
         if(this.count > 2)
         {
            _loc2_ = PBE.mainStage.getChildByName("loading");
            if(_loc2_)
            {
               PBE.mainStage.removeChild(_loc2_);
            }
            owner.removeComponent(this);
         }
      }
   }
}

