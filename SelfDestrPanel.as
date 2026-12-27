package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1996")]
   public dynamic class SelfDestrPanel extends MovieClip
   {
      
      public var destrBtn:SimpleButton;
      
      public function SelfDestrPanel()
      {
         super();
         addFrameScript(0,this.frame1,31,this.frame32,62,this.frame63,63,this.frame64,79,this.frame80);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame32() : *
      {
         stop();
      }
      
      internal function frame63() : *
      {
         stop();
      }
      
      internal function frame64() : *
      {
         stop();
      }
      
      internal function frame80() : *
      {
         stop();
      }
   }
}

