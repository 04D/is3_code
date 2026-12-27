package assets
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol284")]
   public dynamic class EngineFireMov extends MovieClip
   {
      
      public function EngineFireMov()
      {
         super();
         addFrameScript(0,this.frame1,9,this.frame10);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame10() : *
      {
         gotoAndPlay("fire");
      }
   }
}

