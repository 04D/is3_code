package game
{
   import com.bglabs.data.XMLData;
   import flash.utils.Dictionary;
   
   public class LevelPartData
   {
      
      public var windMin:Number = 0;
      
      public var windMax:Number = 0;
      
      public var decorFar:Dictionary;
      
      public var decorFarNum:int = 1;
      
      public var decorNear:Dictionary;
      
      public var decorNearNum:int = 1;
      
      public var decorFront:Dictionary;
      
      public var decorFrontNum:int = 1;
      
      public var obstacles:Dictionary;
      
      public var obstaclesNum:int = 1;
      
      public var bonuses:Dictionary;
      
      public var bonusesNum:int = 5;
      
      public function LevelPartData()
      {
         super();
         this.decorFar = new Dictionary();
         this.decorNear = new Dictionary();
         this.decorFront = new Dictionary();
         this.obstacles = new Dictionary();
         this.bonuses = new Dictionary();
      }
      
      public static function createFromXML(param1:XMLData) : LevelPartData
      {
         var _loc2_:LevelPartData = new LevelPartData();
         _loc2_.initFromXML(param1);
         return _loc2_;
      }
      
      protected static function _readFromXML(param1:XMLData) : Dictionary
      {
         var _loc3_:XMLData = null;
         var _loc5_:int = 0;
         var _loc2_:Dictionary = new Dictionary();
         var _loc4_:int = int(param1.lenght);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = param1.getTableAt(_loc5_);
            _loc2_[_loc3_.getParam("type")] = _loc3_.getParam("chance");
            _loc5_++;
         }
         return _loc2_;
      }
      
      public function initFromXML(param1:XMLData) : void
      {
         this.windMin = param1.getParam("windMin",0);
         this.windMax = param1.getParam("windMax",0);
         this.decorFar = _readFromXML(param1.getTable("decorFar"));
         this.decorNear = _readFromXML(param1.getTable("decorNear"));
         this.decorFront = _readFromXML(param1.getTable("decorFront"));
         this.obstacles = _readFromXML(param1.getTable("obstacles"));
         this.bonuses = _readFromXML(param1.getTable("bonuses"));
      }
      
      public function destroy() : void
      {
         this.decorFar = null;
         this.decorFront = null;
         this.decorNear = null;
         this.obstacles = null;
         this.bonuses = null;
      }
   }
}

