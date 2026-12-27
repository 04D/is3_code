package game.components
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import com.pblabs.engine.entity.IEntity;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.Level;
   import game.LevelPartData;
   import game.builders.BonusBuilder;
   import game.builders.ObstacleBuilder;
   import settings.GameSettings;
   
   public class AiOjectsSpawnComponent extends AnimatedComponent
   {
      
      protected static var _next:int;
      
      protected var _parts:Dictionary;
      
      protected var partSize:Point;
      
      protected var _last_i:int;
      
      protected var _last_j:int;
      
      protected var _width:int;
      
      protected var _deleteWidth:int;
      
      protected var _minPart:int;
      
      public function AiOjectsSpawnComponent()
      {
         super();
         this._width = GameSettings.OBSTACLE_SPAWN_DISTANCE;
         this._deleteWidth = 5;
         this._parts = new Dictionary();
         this.partSize = new Point(GameSettings.PART_WIDTH * GameSettings.OBST_PARTS_MOD,GameSettings.PART_HEIGHT * GameSettings.OBST_PARTS_MOD);
         this._minPart = -2;
      }
      
      public function clearAll() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._parts)
         {
            this._clearPart(_loc1_);
         }
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:Dictionary = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         super.onFrame(param1);
         var _loc2_:Point = PBE.scene.position;
         _loc2_.x = -_loc2_.x;
         _loc2_.y = -_loc2_.y;
         if(_loc2_.x < 0)
         {
            _loc2_.x -= this.partSize.x;
         }
         _loc3_ = int(_loc2_.x / this.partSize.x);
         _loc2_.y -= this.partSize.y;
         _loc4_ = int(_loc2_.y / this.partSize.y);
         if(_loc3_ != this._last_i || _loc4_ != this._last_j)
         {
            _loc8_ = new Dictionary();
            _loc5_ = _loc3_ - this._width;
            while(_loc5_ <= _loc3_ + this._width)
            {
               _loc6_ = int(_loc4_ + this._width);
               while(_loc6_ >= _loc4_ - this._width)
               {
                  if(_loc6_ <= this._minPart)
                  {
                     _loc7_ = _loc5_ + 50000 - _loc6_ * 100000;
                     if(this._parts[_loc7_])
                     {
                        _loc8_[_loc7_] = this._parts[_loc7_];
                        delete this._parts[_loc7_];
                     }
                     else
                     {
                        _loc8_[_loc7_] = this._generatePart(_loc5_,_loc6_,Level.instance.calcPartNumber(-_loc2_.y));
                     }
                  }
                  _loc6_--;
               }
               _loc5_++;
            }
            for(_loc9_ in this._parts)
            {
               _loc7_ = int(_loc9_);
               _loc10_ = -_loc7_ / 100000;
               _loc11_ = _loc7_ % 100000 - 50000;
               if(_loc10_ >= _loc4_ - this._deleteWidth && _loc10_ <= _loc4_ + this._deleteWidth && _loc11_ >= _loc3_ - this._deleteWidth && _loc11_ <= _loc3_ + this._deleteWidth)
               {
                  _loc8_[_loc9_] = this._parts[_loc9_];
               }
               else
               {
                  this._deletePart(_loc9_);
               }
            }
            this._parts = _loc8_;
            this._last_i = _loc3_;
            this._last_j = _loc4_;
         }
      }
      
      protected function _generatePart(param1:int, param2:int, param3:int) : Vector.<String>
      {
         var _loc4_:Vector.<String> = new Vector.<String>();
         var _loc5_:Box2DSpatialComponent = PBE.lookupComponentByName("Rocket","Spatial") as Box2DSpatialComponent;
         var _loc6_:LevelPartData = Level.instance.getPart(param3);
         this.__generateFromDict(param1,param2,_loc6_.obstacles,_loc6_.obstaclesNum,ObstacleBuilder.instance.createObstacle,_loc4_,_loc5_);
         this.__generateFromDict(param1,param2,_loc6_.bonuses,_loc6_.bonusesNum,BonusBuilder.instance.createBonus,_loc4_,_loc5_);
         return _loc4_;
      }
      
      protected function __generateFromDict(param1:int, param2:int, param3:Dictionary, param4:int, param5:Function, param6:Vector.<String>, param7:Box2DSpatialComponent = null) : void
      {
         var _loc8_:IEntity = null;
         var _loc9_:Number = NaN;
         var _loc11_:Point = null;
         var _loc13_:String = null;
         var _loc14_:Vector.<IEntity> = null;
         var _loc15_:int = 0;
         var _loc10_:int = int(param6.length);
         var _loc12_:int = 0;
         while(_loc12_ < param4)
         {
            _loc9_ = Math.random() * 1000;
            for(_loc13_ in param3)
            {
               if(param3[_loc13_] >= _loc9_)
               {
                  if(_loc13_ == "randAst")
                  {
                     _loc14_ = ObstacleBuilder.instance._createRandObst(_loc13_,param1,param2,this.partSize.x,this.partSize.y);
                     _loc15_ = 0;
                     while(_loc15_ < _loc14_.length)
                     {
                        param6[_loc10_] = _loc14_[_loc12_].name;
                        _loc10_++;
                        _loc15_++;
                     }
                  }
                  else
                  {
                     _loc11_ = new Point(int(this.partSize.x * (param1 + Math.random())),int(this.partSize.y * (param2 + Math.random())));
                     if(Boolean(param7) && Point.distance(_loc11_,param7.position) < 500)
                     {
                        if(_loc11_.x < param7.position.x)
                        {
                           _loc11_.x = param7.position.x - 500;
                        }
                        else
                        {
                           _loc11_.x = param7.position.x + 500;
                        }
                     }
                     _loc8_ = param5(_loc13_,_loc11_);
                     if(_loc8_ == null)
                     {
                     }
                     param6[_loc10_] = _loc8_.name;
                     _loc10_++;
                  }
                  break;
               }
               _loc9_ -= param3[_loc13_];
            }
            _loc12_++;
         }
      }
      
      protected function _deletePart(param1:String) : void
      {
         var _loc3_:IEntity = null;
         var _loc2_:Vector.<String> = Vector.<String>(this._parts[param1]);
         var _loc4_:* = int(_loc2_.length - 1);
         while(_loc4_ >= 0)
         {
            _loc3_ = PBE.lookupEntity(_loc2_[_loc4_]);
            if(_loc3_)
            {
               if(_loc3_.lookupComponentByName("run") == null)
               {
                  _loc3_.addComponent(new DeleteOnLeavingZoneComponent(),this.nextName);
               }
            }
            _loc4_--;
         }
         delete this._parts[param1];
      }
      
      protected function _clearPart(param1:String) : void
      {
         var _loc3_:IEntity = null;
         var _loc2_:Vector.<String> = Vector.<String>(this._parts[param1]);
         var _loc4_:* = int(_loc2_.length - 1);
         while(_loc4_ >= 0)
         {
            _loc3_ = PBE.lookupEntity(_loc2_[_loc4_]);
            if(_loc3_)
            {
               _loc3_.destroy();
            }
            _loc4_--;
         }
         delete this._parts[param1];
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:Vector.<String> = null;
         super.onRemove();
         for each(_loc1_ in this._parts)
         {
            _loc1_.length = 0;
         }
         this._parts = null;
      }
      
      protected function get nextName() : String
      {
         var _loc2_:int = int(_next + 1);
         _next = _loc2_;
         return "delComp" + String(_next);
      }
   }
}

