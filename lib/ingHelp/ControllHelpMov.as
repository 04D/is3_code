package lib.ingHelp
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1372")]
   public dynamic class ControllHelpMov extends MovieClip
   {
      
      public var passed_down:MovieClip;
      
      public var doneRight:MovieClip;
      
      public var passed_left:MovieClip;
      
      public var doneLeft:MovieClip;
      
      public var doneDown:MovieClip;
      
      public var passed_right:MovieClip;
      
      public function ControllHelpMov()
      {
         super();
         addFrameScript(32,this.frame33,41,this.frame42);
      }
      
      internal function frame33() : *
      {
         stop();
      }
      
      internal function frame42() : *
      {
         stop();
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

