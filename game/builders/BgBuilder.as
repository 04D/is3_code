package game.builders
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.Level;
   import info.checkpoints.Checkpoint;
   
   public class BgBuilder
   {
      
      protected static var _instace:BgBuilder;
      
      protected var _images:Dictionary;
      
      protected var _sizes:Dictionary;
      
      protected var _heights:Dictionary;
      
      protected var _decorFar:Dictionary;
      
      protected var _decorNear:Dictionary;
      
      protected var _decorFront:Dictionary;
      
      protected var _checkpoints:Dictionary;
      
      public function BgBuilder()
      {
         var _loc1_:Vector.<String> = null;
         var _loc2_:Vector.<Checkpoint> = null;
         super();
         this._images = new Dictionary();
         this._sizes = new Dictionary();
         this._heights = new Dictionary();
         this._decorFar = new Dictionary();
         this._decorFront = new Dictionary();
         this._decorNear = new Dictionary();
         this._checkpoints = new Dictionary();
         _loc1_ = new Vector.<String>();
         _loc1_.push("assets.bg.Sky0_Img");
         _loc1_.push("assets.bg.Sky1_Img");
         _loc1_.push("assets.bg.Sky2_Img");
         _loc1_.push("assets.bg.Sky3_Img");
         _loc1_.push("assets.bg.Sky4_Img");
         _loc1_.push("assets.bg.Sky5_Img");
         _loc1_.push("assets.bg.Sky6_Img");
         _loc1_.push("assets.bg.Sky7_Img");
         this._images["sky"] = _loc1_;
         _loc1_ = new Vector.<String>();
         _loc1_.push("assets.decor.Sky_far1_Img");
         _loc1_.push("assets.decor.Sky_far2_Img");
         _loc1_.push("assets.decor.Sky_far3_Img");
         _loc1_.push("assets.decor.Sky_far4_Img");
         _loc1_.push("assets.decor.Sky_far5_Img");
         _loc1_.push("assets.decor.Sky_far6_Img");
         _loc1_.push("assets.decor.Sky_far7_Img");
         _loc1_.push("assets.decor.Sky_far8_Img");
         _loc1_.push("assets.decor.Sky_far9_Img");
         _loc1_.push("assets.decor.Sky_far10_Img");
         this._decorFar["sky"] = _loc1_;
         _loc1_ = new Vector.<String>();
         _loc1_.push("assets.decor.Sky_near1_Img");
         _loc1_.push("assets.decor.Sky_near2_Img");
         _loc1_.push("assets.decor.Sky_near3_Img");
         _loc1_.push("assets.decor.Sky_near4_Img");
         _loc1_.push("assets.decor.Sky_near5_Img");
         _loc1_.push("assets.decor.Sky_near6_Img");
         _loc1_.push("assets.decor.Sky_near7_Img");
         _loc1_.push("assets.decor.Sky_near8_Img");
         _loc1_.push("assets.decor.Sky_near9_Img");
         _loc1_.push("assets.decor.Sky_near10_Img");
         this._decorNear["sky"] = _loc1_;
         _loc1_ = new Vector.<String>();
         _loc1_.push("assets.decor.Sky_front1_Img");
         _loc1_.push("assets.decor.Sky_front2_Img");
         _loc1_.push("assets.decor.Sky_front3_Img");
         _loc1_.push("assets.decor.Sky_front4_Img");
         _loc1_.push("assets.decor.Sky_front5_Img");
         _loc1_.push("assets.decor.Sky_front6_Img");
         _loc1_.push("assets.decor.Sky_front7_Img");
         _loc1_.push("assets.decor.Sky_front8_Img");
         _loc1_.push("assets.decor.Sky_front9_Img");
         _loc1_.push("assets.decor.Sky_front10_Img");
         this._decorFront["sky"] = _loc1_;
         this._heights["sky"] = 120000;
         this._sizes["sky"] = new Point(1600,700);
         _loc2_ = new Vector.<Checkpoint>();
         this._checkpoints["sky"] = _loc2_;
      }
      
      public static function get instance() : BgBuilder
      {
         if(!_instace)
         {
            _instace = new BgBuilder();
         }
         return _instace;
      }
      
      public function getDecorFar(param1:String) : Vector.<String>
      {
         return this._decorFar[param1];
      }
      
      public function getDecorNear(param1:String) : Vector.<String>
      {
         return this._decorNear[param1];
      }
      
      public function getDecorFront(param1:String) : Vector.<String>
      {
         return this._decorFront[param1];
      }
      
      public function getImages(param1:String) : Vector.<String>
      {
         return this._images[param1];
      }
      
      public function getSize(param1:String) : Point
      {
         return this._sizes[param1];
      }
      
      public function getCheckpoints(param1:String) : Vector.<Checkpoint>
      {
         return Vector.<Checkpoint>(this._checkpoints[param1]);
      }
      
      public function getHeight(param1:String) : int
      {
         return this._heights[param1];
      }
      
      public function getHeightBarPos(param1:Number) : Number
      {
         return param1 / this._heights[Level.SKY];
      }
   }
}

