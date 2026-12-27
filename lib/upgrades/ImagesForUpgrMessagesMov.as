package lib.upgrades
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2109")]
   public dynamic class ImagesForUpgrMessagesMov extends MovieClip
   {
      
      public function ImagesForUpgrMessagesMov()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

