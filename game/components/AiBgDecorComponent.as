package game.components
{
   import com.bglabs.engine.BitmapDataLibrary;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.AnimatedComponent;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.Level;
   import game.LevelPartData;
   import settings.GameSettings;
   
   public class AiBgDecorComponent extends AnimatedComponent
   {
      
      protected var _parts:Dictionary;
      
      protected var partSize:Point;
      
      protected var _last_i:int;
      
      protected var _last_j:int;
      
      protected var _partSizeMod:Number;
      
      protected var _dictionaryName:String;
      
      protected var _minPart:int;
      
      protected var _width:int;
      
      protected var _alpha:Number;
      
      protected var _minX:Number;
      
      protected var _maxX:Number;
      
      protected var _minY:Number;
      
      protected var _maxY:Number;
      
      public function AiBgDecorComponent(param1:String, param2:Number, param3:int = 1, param4:int = -1, param5:Number = 1, param6:Number = 1, param7:Number = 1, param8:Number = 1, param9:Number = 1)
      {
         super();
         this._dictionaryName = param1;
         this._partSizeMod = GameSettings.DECOR_PARTS_MOD * param2;
         this._minPart = param4;
         this._width = param3;
         this._alpha = param9;
         this._minX = param5;
         this._maxX = param6 - param5;
         this._minY = param7;
         this._maxY = param8 - param7;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         this.partSize = new Point(GameSettings.PART_WIDTH * this._partSizeMod,GameSettings.PART_HEIGHT * this._partSizeMod);
         this._parts = new Dictionary();
         this._last_j = 1;
      }
      
      override protected function onRemove() : void
      {
         var _loc1_:String = null;
         super.onRemove();
         for(_loc1_ in this._parts)
         {
            this._deletePart(_loc1_);
         }
         this._parts = null;
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:Dictionary = null;
         var _loc2_:Point = PBE.scene.position;
         _loc2_.x = -_loc2_.x;
         _loc2_.y = -_loc2_.y;
         var _loc3_:DisplayContainerRenderer = owner.lookupComponentByName("Img") as DisplayContainerRenderer;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:Point = _loc3_.position;
         var _loc5_:Point = new Point(_loc2_.x - _loc4_.x,_loc2_.y - _loc4_.y);
         _loc10_ = Level.instance.calcPartNumber(-_loc2_.y);
         if(_loc5_.x < 0)
         {
            _loc5_.x -= this.partSize.x;
         }
         _loc6_ = int(_loc5_.x / this.partSize.x);
         if(_loc5_.y > 0)
         {
            _loc5_.y = 0;
         }
         _loc5_.y -= this.partSize.y;
         _loc7_ = int(_loc5_.y / this.partSize.y);
         if(_loc6_ != this._last_i || _loc7_ != this._last_j)
         {
            _loc12_ = new Dictionary();
            _loc8_ = _loc6_ - this._width;
            while(_loc8_ <= _loc6_ + this._width)
            {
               _loc9_ = _loc7_ - this._width;
               while(_loc9_ <= _loc7_ + this._width)
               {
                  if(_loc9_ <= this._minPart)
                  {
                     _loc11_ = String(_loc8_ + "_" + _loc9_);
                     if(this._parts[_loc11_])
                     {
                        _loc12_[_loc11_] = this._parts[_loc11_];
                        delete this._parts[_loc11_];
                     }
                     else
                     {
                        _loc12_[_loc11_] = this._addBitmapsToParent(this._generatePart(_loc8_,_loc9_,_loc10_),_loc3_.container);
                     }
                  }
                  _loc9_++;
               }
               _loc8_++;
            }
            for(_loc11_ in this._parts)
            {
               this._deletePart(_loc11_);
            }
            this._parts = _loc12_;
            this._last_i = _loc6_;
            this._last_j = _loc7_;
         }
      }
      
      protected function _generatePart(param1:int, param2:int, param3:int) : Vector.<Bitmap>
      {
         var _loc8_:Number = NaN;
         var _loc9_:Bitmap = null;
         var _loc12_:String = null;
         var _loc4_:Vector.<Bitmap> = new Vector.<Bitmap>();
         var _loc5_:LevelPartData = Level.instance.getPart(param3);
         var _loc6_:Dictionary = _loc5_[this._dictionaryName];
         var _loc7_:int = int(_loc5_[this._dictionaryName + "Num"]);
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         while(_loc11_ < _loc7_)
         {
            _loc8_ = Math.random() * 1000;
            for(_loc12_ in _loc6_)
            {
               if(_loc6_[_loc12_] >= _loc8_)
               {
                  _loc9_ = BitmapDataLibrary.instance.getBitmap(_loc12_);
                  _loc9_.alpha = this._alpha;
                  if(Math.random() < 0.5)
                  {
                     _loc9_.scaleX = -1;
                  }
                  _loc9_.x = int(this.partSize.x * (param1 + Math.random())) - int(_loc9_.width * 0.5);
                  _loc9_.y = int(this.partSize.y * (param2 + Math.random())) - int(_loc9_.height * 0.5);
                  _loc4_[_loc10_] = _loc9_;
                  _loc10_++;
                  break;
               }
               _loc8_ -= _loc6_[_loc12_];
            }
            _loc11_++;
         }
         return _loc4_;
      }
      
      protected function _deletePart(param1:String) : void
      {
         var _loc2_:Vector.<Bitmap> = Vector.<Bitmap>(this._parts[param1]);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_].parent)
            {
               _loc2_[_loc3_].parent.removeChild(_loc2_[_loc3_]);
            }
            _loc3_++;
         }
         delete this._parts[param1];
      }
      
      protected function _addBitmapsToParent(param1:Vector.<Bitmap>, param2:DisplayObjectContainer) : Vector.<Bitmap>
      {
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            param2.addChild(param1[_loc4_]);
            _loc4_++;
         }
         return param1;
      }
      
      protected function getRandom(param1:Number, param2:Number) : Number
      {
         if(param2 == 0)
         {
            return param2;
         }
         return Math.random() * param2 + param1;
      }
   }
}

