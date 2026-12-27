package game.components
{
   import com.pblabs.engine.debug.Logger;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   
   public class DisplayContainerRenderer extends DisplayObjectRenderer
   {
      
      public function DisplayContainerRenderer()
      {
         super();
         displayObject = new Sprite();
      }
      
      public function set container(param1:DisplayObjectContainer) : void
      {
         displayObject = param1;
      }
      
      public function get container() : DisplayObjectContainer
      {
         if(!(displayObject is DisplayObjectContainer))
         {
            Logger.warn(this,"get container","displayObject is not DisplayObjectContainer");
         }
         return displayObject as DisplayObjectContainer;
      }
   }
}

