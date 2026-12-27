package lib.ingHelp
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1424")]
   public dynamic class BoostHelpMov extends MovieClip
   {
      
      public var passed_up:MovieClip;
      
      public function BoostHelpMov()
      {
         super();
         addFrameScript(11,this.frame12,17,this.frame18);
      }
      
      internal function frame12() : *
      {
         stop();
      }
      
      internal function frame18() : *
      {
         stop();
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

