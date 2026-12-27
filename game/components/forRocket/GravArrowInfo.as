package game.components.forRocket
{
   public class GravArrowInfo
   {
      
      public var rot:Number;
      
      public var scale:Number;
      
      public var type:String;
      
      public function GravArrowInfo(param1:Number, param2:Number, param3:String)
      {
         super();
         this.rot = param2;
         this.scale = param1;
         this.type = param3;
      }
   }
}

