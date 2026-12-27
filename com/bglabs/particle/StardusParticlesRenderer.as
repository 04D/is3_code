package com.bglabs.particle
{
   import com.pblabs.box2D.Box2DSpatialComponent;
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.entity.PropertyReference;
   import com.pblabs.engine.resource.XMLResource;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Sprite;
   import flash.geom.Point;
   import idv.cjcat.stardust.common.actions.*;
   import idv.cjcat.stardust.common.clocks.*;
   import idv.cjcat.stardust.common.initializers.*;
   import idv.cjcat.stardust.common.math.*;
   import idv.cjcat.stardust.common.xml.*;
   import idv.cjcat.stardust.twoD.actions.*;
   import idv.cjcat.stardust.twoD.display.*;
   import idv.cjcat.stardust.twoD.emitters.*;
   import idv.cjcat.stardust.twoD.initializers.*;
   import idv.cjcat.stardust.twoD.renderers.*;
   import idv.cjcat.stardust.twoD.zones.*;
   
   public class StardusParticlesRenderer extends com.pblabs.rendering2D.DisplayObjectRenderer
   {
      
      private var _fileName:String;
      
      private var _loading:Boolean = false;
      
      private var _loaded:Boolean = false;
      
      private var _failed:Boolean = false;
      
      private var _resource:XMLResource = null;
      
      private var _emitterOffset:Point = new Point();
      
      private var _emitterRotationProperty:PropertyReference;
      
      private var _emitterPositionProperty:PropertyReference;
      
      private var _renderer:StardusRenderer;
      
      private var _emitters:Array = new Array();
      
      public function StardusParticlesRenderer()
      {
         super();
         var _loc1_:Sprite = new Sprite();
         this._renderer = new StardusRenderer(_loc1_);
         displayObject = _loc1_;
      }
      
      public function get numbEmiters() : uint
      {
         return this._emitters.length;
      }
      
      public function get emitterPositionProperty() : PropertyReference
      {
         return this._emitterPositionProperty;
      }
      
      public function set emitterPositionProperty(param1:PropertyReference) : void
      {
         this._emitterPositionProperty = param1;
      }
      
      public function get emitterRotationProperty() : PropertyReference
      {
         return this._emitterRotationProperty;
      }
      
      public function set emitterRotationProperty(param1:PropertyReference) : void
      {
         this._emitterRotationProperty = param1;
      }
      
      public function get emitterOffset() : Point
      {
         return this._emitterOffset;
      }
      
      public function set emitterOffset(param1:Point) : void
      {
         this._emitterOffset = param1;
      }
      
      public function get fileName() : String
      {
         return this._fileName;
      }
      
      public function set fileName(param1:String) : void
      {
         if(this.fileName != param1)
         {
            this._fileName = param1;
            this._loading = true;
            PBE.resourceManager.load(this._fileName,XMLResource,this.onLoaded,this.onFailed,false);
         }
      }
      
      public function get loading() : Boolean
      {
         return this._loading;
      }
      
      public function get loaded() : Boolean
      {
         return this._loaded;
      }
      
      public function get failed() : Boolean
      {
         return this._failed;
      }
      
      public function getEmiterByName(param1:String) : StardusEmitter
      {
         var _loc2_:StardusEmitter = null;
         for each(_loc2_ in this._emitters)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getEmiter(param1:uint) : StardusEmitter
      {
         if(param1 >= this._emitters.length)
         {
            return null;
         }
         return this._emitters[param1] as StardusEmitter;
      }
      
      public function getEmitersCound() : uint
      {
         return this._emitters.length;
      }
      
      public function addEmitter(param1:StardusEmitter) : void
      {
         if(param1)
         {
            this._emitters.push(param1);
            this._renderer.addEmitter(param1);
         }
      }
      
      public function removeEmitter(param1:StardusEmitter) : void
      {
         var _loc3_:StardusEmitter = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this._emitters.length)
         {
            _loc3_ = this._emitters[_loc2_] as StardusEmitter;
            if(param1 == _loc3_)
            {
               this._emitters.splice(_loc2_,1);
            }
            _loc2_++;
         }
         this._renderer.removeEmitter(param1);
      }
      
      public function removeAllEmiters() : void
      {
         var _loc2_:StardusEmitter = null;
         var _loc1_:* = int(this._emitters.length - 1);
         while(_loc1_ >= 0)
         {
            _loc2_ = this._emitters[_loc1_] as StardusEmitter;
            this._emitters.splice(_loc1_,1);
            this._renderer.removeEmitter(_loc2_);
            _loc1_--;
         }
         this._emitters.length = 0;
      }
      
      public function stopAllEmiters() : void
      {
         var _loc1_:StardusEmitter = null;
         for each(_loc1_ in this._emitters)
         {
            _loc1_.stop();
         }
      }
      
      public function startAllEmiters() : void
      {
         var _loc1_:StardusEmitter = null;
         for each(_loc1_ in this._emitters)
         {
            _loc1_.start();
         }
      }
      
      override public function onFrame(param1:Number) : void
      {
         var _loc5_:Point = null;
         var _loc6_:StardusEmitter = null;
         super.onFrame(param1);
         if(!owner)
         {
            return;
         }
         var _loc2_:Box2DSpatialComponent = owner.lookupComponentByName("Spatial") as Box2DSpatialComponent;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Point = _loc2_.position;
         var _loc4_:Number = _loc2_.rotation * Math.PI / 180;
         for each(_loc6_ in this._emitters)
         {
            _loc5_ = new Point();
            _loc5_.x = this.emitterOffset.x * Math.cos(_loc4_) - this.emitterOffset.y * Math.sin(_loc4_) + _loc3_.x;
            _loc5_.y = this.emitterOffset.x * Math.sin(_loc4_) + this.emitterOffset.y * Math.cos(_loc4_) + _loc3_.y;
            _loc6_.position = _loc5_;
            _loc6_.step();
         }
      }
      
      public function clearRenderer() : void
      {
      }
      
      private function onFailed(param1:XMLResource) : void
      {
         this._loading = false;
         this._failed = true;
      }
      
      private function onLoaded(param1:XMLResource) : void
      {
         this._loading = false;
         this._loaded = true;
         this._resource = param1;
         this.builderEmittersFromXML();
      }
      
      private function builderEmittersFromXML() : void
      {
         var _loc1_:XMLBuilder = new XMLBuilder();
         _loc1_.registerClass(Age);
         _loc1_.registerClass(Accelerate);
         _loc1_.registerClass(DeathLife);
         _loc1_.registerClass(Move);
         _loc1_.registerClass(ScaleCurve);
         _loc1_.registerClass(SteadyClock);
         _loc1_.registerClass(DisplayObjectClass);
         _loc1_.registerClass(Position);
         _loc1_.registerClass(Life);
         _loc1_.registerClass(Rotation);
         _loc1_.registerClass(Velocity);
         _loc1_.registerClass(UniformRandom);
         _loc1_.registerClass(StardusRenderer);
         _loc1_.registerClass(LazySectorZone);
         _loc1_.registerClass(SinglePoint);
         _loc1_.registerClass(StardusEmitter);
         _loc1_.buildFromXML(this._resource.XMLData);
         var _loc2_:DisplayObjectClass = _loc1_.getElementByName("DisplayObjectClass_0") as DisplayObjectClass;
         _loc2_.displayObjectClass = Circle;
         var _loc3_:StardusEmitter = _loc1_.getElementByName("Emitter2D_0") as StardusEmitter;
         _loc3_.singlePoint = _loc1_.getElementByName("SinglePoint_0") as SinglePoint;
         this.addEmitter(_loc3_);
      }
   }
}

