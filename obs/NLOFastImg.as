package obs
{
   import flash.display.MovieClip;
   import img.misc.PointImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol991")]
   public dynamic class NLOFastImg extends MovieClip
   {
      
      public var point3:PointImg;
      
      public var gift_0:MovieClip;
      
      public var gift_1:MovieClip;
      
      public var gift_2:MovieClip;
      
      public var gift_3:MovieClip;
      
      public var gift_4:MovieClip;
      
      public var point0:PointImg;
      
      public var point1:PointImg;
      
      public var point2:PointImg;
      
      public function NLOFastImg()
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

