package upg_ach_game.player.statistic
{
   import com.bglabs.data.UserData;
   
   public class Stat
   {
      
      public static const TYPE_SUMM:int = 0;
      
      public static const TYPE_MAX:int = 1;
      
      public static const TYPE_MIN:int = 2;
      
      public static const TYPE_AVARAGE:int = 3;
      
      public static const TYPE_REPLACE:int = 4;
      
      protected var _func:Function;
      
      protected var _default:Number;
      
      protected var _value:Number;
      
      protected var _name:String;
      
      protected var _temporary:Boolean;
      
      protected var _needSave:Boolean;
      
      protected var _callback:Function;
      
      public function Stat(param1:Function, param2:String, param3:Boolean = false, param4:Number = 0, param5:Boolean = true)
      {
         super();
         this._name = param2;
         this._func = param1;
         this._default = param4;
         this._value = this._default;
         this._temporary = param3;
         this._needSave = param5;
      }
      
      public static function summ(param1:Number, param2:Number) : Number
      {
         return param1 + param2;
      }
      
      public static function max(param1:Number, param2:Number) : Number
      {
         if(param2 > param1)
         {
            return param2;
         }
         return param1;
      }
      
      public static function min(param1:Number, param2:Number) : Number
      {
         if(param2 < param1)
         {
            return param2;
         }
         return param1;
      }
      
      public static function avarage(param1:Number, param2:Number) : Number
      {
         return (param1 + param2) / 2;
      }
      
      public static function replace(param1:Number, param2:Number) : Number
      {
         return param2;
      }
      
      public function reset(param1:Boolean = false) : void
      {
         if(this._temporary || param1)
         {
            this._value = this._default;
         }
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function getValue() : Number
      {
         return this._value;
      }
      
      public function setValue(param1:Number) : void
      {
         this._value = this._func.apply(this,[this._value,param1]);
         if(this._callback != null)
         {
            this._callback(this._name,this._value);
         }
      }
      
      public function initValue(param1:Number) : void
      {
         this._value = param1;
      }
      
      public function addCallback(param1:Function) : void
      {
         this._callback = param1;
      }
      
      public function removeCallback() : void
      {
         this._callback = null;
      }
      
      public function save() : void
      {
         if(this._needSave)
         {
            UserData.instance.setData(this._name,this.getValue());
         }
      }
      
      public function load() : void
      {
         this.removeCallback();
         this.initValue(Number(UserData.instance.getData(this._name,this._default)));
      }
   }
}

