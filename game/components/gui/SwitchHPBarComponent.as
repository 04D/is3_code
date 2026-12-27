package game.components.gui
{
   import com.pblabs.engine.PBE;
   import com.pblabs.engine.components.TickedComponent;
   import upg_ach_game.BGE;
   
   public class SwitchHPBarComponent extends TickedComponent
   {
      
      protected var _speed:int = 1;
      
      protected var _offset:int = 51;
      
      protected var _startPos:int;
      
      protected var _endPos:int;
      
      public function SwitchHPBarComponent()
      {
         super();
         var _loc1_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc1_)
         {
            this._offset = _loc1_.gameWindow.hpPanel.width + 1;
            this._startPos = _loc1_.gameWindow.hpPanel.x;
            this._endPos = this._startPos - this._offset;
            this._speed = -int(this._offset / 15);
         }
         else
         {
            BGE.log("Error: not found UIcomponent while switching hp");
         }
      }
      
      override public function onTick(param1:Number) : void
      {
         var _loc2_:UIComponent = PBE.lookupComponentByName("game","ui") as UIComponent;
         if(_loc2_)
         {
            _loc2_.gameWindow.hpPanel.x += this._speed;
            if(this._speed < 0)
            {
               if(_loc2_.gameWindow.hpPanel.x <= this._endPos)
               {
                  _loc2_.gameWindow.hpPanel.x = this._endPos;
                  this._endPos = this._startPos;
                  this._speed *= -1;
                  _loc2_.lockHP = false;
                  _loc2_.updateRocketHealth();
               }
            }
            else if(_loc2_.gameWindow.hpPanel.x >= this._endPos)
            {
               _loc2_.gameWindow.hpPanel.x = this._endPos;
               owner.removeComponent(this);
            }
         }
         else
         {
            BGE.log("Error: not found UIcomponent during update");
         }
      }
   }
}

