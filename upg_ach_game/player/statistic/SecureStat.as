package upg_ach_game.player.statistic
{
   public class SecureStat extends Stat
   {
      
      protected var _encVal:uint;
      
      public function SecureStat(param1:Function, param2:String, param3:Boolean = false, param4:Number = 0, param5:Boolean = true)
      {
         super(param1,param2,param3,param4,param5);
         this._encVal = this._encode(_value);
      }
      
      override public function setValue(param1:Number) : void
      {
         _value = _func.apply(this,[this._decode(this._encVal),param1]);
         this._encVal = this._encode(_value);
         if(_callback != null)
         {
            _callback(_name,_value);
         }
      }
      
      override public function getValue() : Number
      {
         return this._decode(this._encVal);
      }
      
      override public function reset(param1:Boolean = false) : void
      {
         if(_temporary || param1)
         {
            _value = _default;
            this._encVal = this._encode(_value);
         }
      }
      
      override public function initValue(param1:Number) : void
      {
         _value = param1;
         this._encVal = this._encode(_value);
      }
      
      protected function _encode(param1:Number) : uint
      {
         return param1 * 100 ^ 0x01AC57B8;
      }
      
      protected function _decode(param1:uint) : Number
      {
         return Number(param1 ^ 0x01AC57B8) / 100;
      }
   }
}

