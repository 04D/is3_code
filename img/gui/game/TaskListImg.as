package img.gui.game
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol787")]
   public dynamic class TaskListImg extends MovieClip
   {
      
      public var complete:MovieClip;
      
      public var nameTxt:TextField;
      
      public function TaskListImg()
      {
         super();
         addFrameScript(0,this.frame1,10,this.frame11);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame11() : *
      {
         stop();
      }
   }
}

