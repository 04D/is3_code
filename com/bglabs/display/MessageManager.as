package com.bglabs.display
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class MessageManager
   {
      
      public static const TY_ALL:int = 0;
      
      public static const TY_QUERRY:int = 1;
      
      public static const TY_UNDER:int = 2;
      
      protected var _msgOffsetY:int = 50;
      
      protected var _msgList:Vector.<MovieClip>;
      
      protected var _displayType:int;
      
      protected var _holder:Sprite;
      
      public var active:Boolean;
      
      public var hold:Boolean;
      
      public function MessageManager()
      {
         super();
         this._holder = new Sprite();
         this._msgList = new Vector.<MovieClip>();
         this.active = true;
         this.hold = false;
         this._displayType = TY_QUERRY;
      }
      
      public function setDisplayType(param1:int) : void
      {
         this._displayType = param1;
      }
      
      public function addMessage(param1:MovieClip) : void
      {
         if(this.active)
         {
            param1.mouseEnabled = false;
            param1.mouseChildren = false;
            this._msgList.push(param1);
            this._holder.addChild(param1);
            param1.stop();
            if(this._displayType == TY_QUERRY)
            {
               param1.visible = false;
            }
            if(this._displayType == TY_UNDER && this._msgList.length > 1)
            {
               param1.y = this._msgList[this._msgList.length - 2].y + this._msgOffsetY;
            }
         }
      }
      
      public function update() : void
      {
         var _loc1_:* = 0;
         if(this.hold)
         {
            return;
         }
         switch(this._displayType)
         {
            case TY_QUERRY:
               if(this._msgList.length > 0)
               {
                  if(this._msgList[0].currentFrame == this._msgList[0].totalFrames)
                  {
                     this._holder.removeChild(this._msgList[0]);
                     this._msgList.splice(0,1);
                  }
                  else
                  {
                     this._msgList[0].visible = true;
                     this._msgList[0].nextFrame();
                  }
               }
               break;
            default:
               _loc1_ = int(this._msgList.length - 1);
               while(_loc1_ >= 0)
               {
                  if(this._msgList[_loc1_].currentFrame == this._msgList[_loc1_].totalFrames)
                  {
                     this._holder.removeChild(this._msgList[_loc1_]);
                     this._msgList[_loc1_] = null;
                     this._msgList.splice(_loc1_,1);
                  }
                  else
                  {
                     this._msgList[_loc1_].nextFrame();
                  }
                  _loc1_--;
               }
         }
      }
      
      public function addParent(param1:DisplayObjectContainer) : void
      {
         if(this._holder.parent)
         {
            this.removeParent();
         }
         param1.addChild(this._holder);
      }
      
      public function removeParent() : void
      {
         if(this._holder.parent)
         {
            this._holder.parent.removeChild(this._holder);
         }
      }
      
      public function get x() : Number
      {
         return this._holder.x;
      }
      
      public function set x(param1:Number) : void
      {
         this._holder.x = param1;
      }
      
      public function get y() : Number
      {
         return this._holder.y;
      }
      
      public function set y(param1:Number) : void
      {
         this._holder.y = param1;
      }
   }
}

