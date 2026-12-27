package com.pblabs.box2D
{
   import Box2D.Dynamics.b2DebugDraw;
   import com.pblabs.engine.debug.Logger;
   import com.pblabs.rendering2D.DisplayObjectRenderer;
   import flash.display.Sprite;
   
   public class Box2DDebugComponent extends DisplayObjectRenderer
   {
      
      private var _manager:Box2DManagerComponent = null;
      
      protected var _drawer:b2DebugDraw = new b2DebugDraw();
      
      protected var _drawShapes:Boolean = true;
      
      protected var _drawJoints:Boolean = true;
      
      protected var _drawCoreShapes:Boolean = false;
      
      protected var _drawAABB:Boolean = false;
      
      protected var _drawOBB:Boolean = false;
      
      protected var _drawPairs:Boolean = false;
      
      protected var _drawCenterOfMass:Boolean = false;
      
      public function Box2DDebugComponent()
      {
         super();
      }
      
      public function get spatialManager() : Box2DManagerComponent
      {
         return this._manager;
      }
      
      public function set spatialManager(param1:Box2DManagerComponent) : void
      {
         this._manager = param1;
      }
      
      public function get manager() : Box2DManagerComponent
      {
         Logger.warn(this,"get manager","manager is deprecated; switch to spatialManager.");
         return this.spatialManager;
      }
      
      public function set manager(param1:Box2DManagerComponent) : void
      {
         this.spatialManager = param1;
         Logger.warn(this,"set manager","manager is deprecated; switch to spatialManager.");
      }
      
      override public function get layerIndex() : int
      {
         if(Boolean(scene) && Boolean(scene.layerCount))
         {
            return scene.layerCount - 1;
         }
         return 0;
      }
      
      override protected function onAdd() : void
      {
         super.onAdd();
         displayObject = new Sprite();
         _zIndex = 30000;
         this._drawer.m_sprite = displayObject as Sprite;
         this._drawer.m_fillAlpha = 0.3;
         this._drawer.m_lineThickness = 1;
         this.applyDebugFlags();
      }
      
      override protected function onRemove() : void
      {
         super.onRemove();
      }
      
      override protected function onReset() : void
      {
         if(this.spatialManager)
         {
            this.spatialManager.setDebugDrawer(this._drawer);
         }
      }
      
      public function get drawShapes() : Boolean
      {
         return this._drawShapes;
      }
      
      public function set drawShapes(param1:Boolean) : void
      {
         this._drawShapes = param1;
         this.applyDebugFlags();
      }
      
      public function get drawJoints() : Boolean
      {
         return this._drawJoints;
      }
      
      public function set drawJoints(param1:Boolean) : void
      {
         this._drawJoints = param1;
         this.applyDebugFlags();
      }
      
      public function get drawCoreShapes() : Boolean
      {
         return this._drawCoreShapes;
      }
      
      public function set drawCoreShapes(param1:Boolean) : void
      {
         this._drawCoreShapes = param1;
         this.applyDebugFlags();
      }
      
      public function get drawAABB() : Boolean
      {
         return this._drawAABB;
      }
      
      public function set drawAABB(param1:Boolean) : void
      {
         this._drawAABB = param1;
         this.applyDebugFlags();
      }
      
      public function get drawOBB() : Boolean
      {
         return this._drawOBB;
      }
      
      public function set drawOBB(param1:Boolean) : void
      {
         this._drawOBB = param1;
         this.applyDebugFlags();
      }
      
      public function get drawPairs() : Boolean
      {
         return this._drawPairs;
      }
      
      public function set drawPairs(param1:Boolean) : void
      {
         this._drawPairs = param1;
         this.applyDebugFlags();
      }
      
      public function get drawCenterOfMass() : Boolean
      {
         return this._drawCenterOfMass;
      }
      
      public function set drawCenterOfMass(param1:Boolean) : void
      {
         this._drawCenterOfMass = param1;
         this.applyDebugFlags();
      }
      
      public function applyDebugFlags() : void
      {
         if(this._drawShapes)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_shapeBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_shapeBit);
         }
         if(this._drawJoints)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_jointBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_jointBit);
         }
         if(this._drawCoreShapes)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_coreShapeBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_coreShapeBit);
         }
         if(this._drawAABB)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_aabbBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_aabbBit);
         }
         if(this._drawOBB)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_obbBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_obbBit);
         }
         if(this._drawPairs)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_pairBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_pairBit);
         }
         if(this._drawCenterOfMass)
         {
            this._drawer.AppendFlags(b2DebugDraw.e_centerOfMassBit);
         }
         else
         {
            this._drawer.ClearFlags(b2DebugDraw.e_centerOfMassBit);
         }
      }
   }
}

