package lib.sponsor
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol210")]
   public dynamic class SponsorIntroMov extends MovieClip
   {
      
      public function SponsorIntroMov()
      {
         super();
         addFrameScript(224,this.frame225);
      }
      
      internal function frame225() : *
      {
         stop();
         dispatchEvent(new Event(Event.COMPLETE));
      }
   }
}

