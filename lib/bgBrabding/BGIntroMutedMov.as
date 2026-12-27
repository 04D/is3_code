package lib.bgBrabding
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol168")]
   public dynamic class BGIntroMutedMov extends MovieClip
   {
      
      public function BGIntroMutedMov()
      {
         super();
         addFrameScript(180,this.frame181);
      }
      
      internal function frame181() : *
      {
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

