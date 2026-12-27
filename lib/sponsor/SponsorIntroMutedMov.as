package lib.sponsor
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol179")]
   public dynamic class SponsorIntroMutedMov extends MovieClip
   {
      
      public function SponsorIntroMutedMov()
      {
         super();
         addFrameScript(224,this.frame225);
      }
      
      internal function frame225() : *
      {
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

