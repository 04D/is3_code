package game.components.gameEnd
{
   import com.pblabs.engine.components.TickedComponent;
   import img.gui.result.ResultAnimMov;
   import screen.ResultScreen;
   
   public class GameResultComponent extends TickedComponent
   {
      
      public var resultScreen:ResultScreen;
      
      public function GameResultComponent(param1:ResultAnimMov, param2:Boolean)
      {
         super();
         this.resultScreen = new ResultScreen(param1,param2);
         this.resultScreen.window.giftImg.visible = false;
         this.resultScreen.window.candyImg.visible = false;
      }
      
      override public function onTick(param1:Number) : void
      {
         this.resultScreen.update();
      }
   }
}

