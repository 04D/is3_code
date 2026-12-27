package info.checkpoints
{
   import flash.utils.Dictionary;
   import game.Level;
   import game.builders.BgBuilder;
   
   public class ChechpointsManager
   {
      
      protected var checkpoints:Dictionary;
      
      public function ChechpointsManager()
      {
         super();
         this.load();
      }
      
      public function getCheckpoints(param1:String) : Vector.<Checkpoint>
      {
         return Vector.<Checkpoint>(this.checkpoints[param1]);
      }
      
      public function deleteCheckpoints() : void
      {
         this.clearCheckpoints();
         this.checkpoints = null;
      }
      
      public function clearCheckpoints() : void
      {
         var _loc1_:Vector.<Checkpoint> = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.checkpoints)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].clear();
               _loc2_++;
            }
         }
      }
      
      protected function resetCheckpoints() : void
      {
         var _loc1_:Vector.<Checkpoint> = null;
         var _loc2_:Vector.<Checkpoint> = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this.checkpoints = new Dictionary();
         _loc1_ = new Vector.<Checkpoint>();
         _loc2_ = BgBuilder.instance.getCheckpoints(Level.SKY);
         _loc4_ = int(_loc2_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc1_[_loc3_] = _loc2_[_loc3_];
            _loc3_++;
         }
         this.checkpoints[Level.SKY] = _loc1_;
      }
      
      public function save() : void
      {
         var _loc1_:Vector.<Checkpoint> = null;
         var _loc2_:int = 0;
         for each(_loc1_ in this.checkpoints)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].save();
               _loc2_++;
            }
         }
      }
      
      public function load() : void
      {
         var _loc1_:Vector.<Checkpoint> = null;
         var _loc2_:int = 0;
         this.resetCheckpoints();
         for each(_loc1_ in this.checkpoints)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc1_[_loc2_].load();
               _loc2_++;
            }
         }
      }
   }
}

