package info
{
   import com.bglabs.data.UserData;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import lib.ingHelp.AirshipHelpMov;
   import lib.ingHelp.BFuelHelpMov;
   import lib.ingHelp.BigUFOtlHelpMov;
   import lib.ingHelp.BoostHelpMov;
   import lib.ingHelp.ControllHelpMov;
   import lib.ingHelp.FuelHelpMov;
   import lib.ingHelp.GiftHelpMov;
   import lib.ingHelp.LightningHelpMov;
   import lib.ingHelp.MoneyHelpMov;
   import lib.ingHelp.MoneyNewHelpMov;
   import lib.ingHelp.RepairHelpMov;
   import lib.ingHelp.SmObstlHelpMov;
   import lib.ingHelp.SmUFOtlHelpMov;
   import lib.ingHelp.SpeedUpHelpMov;
   
   public class IngameHelpManager
   {
      
      public static const GIFT1:String = "ih_gift1";
      
      public static const GIFT2:String = "ih_gift2";
      
      public static const GIFT3:String = "ih_gift3";
      
      public static const GIFT4:String = "ih_gift4";
      
      public static const FUEL:String = "ih_f";
      
      public static const BFUEL:String = "ih_bf";
      
      public static const MONEY1:String = "ih_m1";
      
      public static const MONEY2:String = "ih_m2";
      
      public static const MONEY3:String = "ih_m3";
      
      public static const MONEY4:String = "ih_m4";
      
      public static const MONEY5:String = "ih_m5";
      
      public static const REPAIR:String = "ih_r";
      
      public static const SPEEDUP:String = "ih_sg";
      
      public static const BIG_OBST:String = "ih_bo";
      
      public static const SM_OBST:String = "ih_so";
      
      public static const SM_UFO:String = "ih_ufo";
      
      public static const BIG_UFO:String = "big_ufo";
      
      public static const SHTORM:String = "ih_l";
      
      public static const CONTROL:String = "ih_bc";
      
      public static const BOOSTERS:String = "ih_b";
      
      public var data:Dictionary;
      
      public function IngameHelpManager()
      {
         super();
         this.data = new Dictionary();
         this.load();
      }
      
      public static function createImg(param1:String) : MovieClip
      {
         switch(param1)
         {
            case BFUEL:
               return new BFuelHelpMov();
            case FUEL:
               return new FuelHelpMov();
            case MONEY1:
               return new MoneyHelpMov();
            case MONEY2:
            case MONEY3:
            case MONEY4:
            case MONEY5:
               return new MoneyNewHelpMov();
            case GIFT1:
            case GIFT2:
            case GIFT3:
            case GIFT4:
               return new GiftHelpMov();
            case REPAIR:
               return new RepairHelpMov();
            case BIG_OBST:
               return new AirshipHelpMov();
            case SM_OBST:
               return new SmObstlHelpMov();
            case SHTORM:
               return new LightningHelpMov();
            case SPEEDUP:
               return new SpeedUpHelpMov();
            case CONTROL:
               return new ControllHelpMov();
            case BOOSTERS:
               return new BoostHelpMov();
            case SM_UFO:
               return new SmUFOtlHelpMov();
            case BIG_UFO:
               return new BigUFOtlHelpMov();
            default:
               return new MovieClip();
         }
      }
      
      public function isAllready() : Boolean
      {
         var _loc1_:String = null;
         for(_loc1_ in this.data)
         {
            if(!this.data[_loc1_])
            {
               return false;
            }
         }
         return true;
      }
      
      public function save() : void
      {
         UserData.instance.setData(FUEL,this.data[FUEL]);
         UserData.instance.setData(BFUEL,this.data[BFUEL]);
         UserData.instance.setData(MONEY1,this.data[MONEY1]);
         UserData.instance.setData(MONEY2,this.data[MONEY2]);
         UserData.instance.setData(MONEY3,this.data[MONEY3]);
         UserData.instance.setData(MONEY4,this.data[MONEY4]);
         UserData.instance.setData(MONEY5,this.data[MONEY5]);
         UserData.instance.setData(GIFT1,this.data[GIFT1]);
         UserData.instance.setData(GIFT2,this.data[GIFT2]);
         UserData.instance.setData(GIFT3,this.data[GIFT3]);
         UserData.instance.setData(GIFT4,this.data[GIFT4]);
         UserData.instance.setData(REPAIR,this.data[REPAIR]);
         UserData.instance.setData(SPEEDUP,this.data[SPEEDUP]);
         UserData.instance.setData(BIG_OBST,this.data[BIG_OBST]);
         UserData.instance.setData(SM_OBST,this.data[SM_OBST]);
         UserData.instance.setData(SHTORM,this.data[SHTORM]);
         UserData.instance.setData(CONTROL,this.data[CONTROL]);
         UserData.instance.setData(BOOSTERS,this.data[BOOSTERS]);
         UserData.instance.setData(SM_UFO,this.data[SM_UFO]);
         UserData.instance.setData(BIG_UFO,this.data[BIG_UFO]);
      }
      
      public function load() : void
      {
         this.data[BFUEL] = UserData.instance.getData(BFUEL,false);
         this.data[FUEL] = UserData.instance.getData(FUEL,false);
         this.data[GIFT1] = UserData.instance.getData(GIFT1,false);
         this.data[GIFT2] = UserData.instance.getData(GIFT2,false);
         this.data[GIFT3] = UserData.instance.getData(GIFT3,false);
         this.data[GIFT4] = UserData.instance.getData(GIFT4,false);
         this.data[MONEY1] = UserData.instance.getData(MONEY1,false);
         this.data[MONEY2] = UserData.instance.getData(MONEY2,false);
         this.data[MONEY3] = UserData.instance.getData(MONEY3,false);
         this.data[MONEY4] = UserData.instance.getData(MONEY4,false);
         this.data[MONEY5] = UserData.instance.getData(MONEY5,false);
         this.data[REPAIR] = UserData.instance.getData(REPAIR,false);
         this.data[SPEEDUP] = UserData.instance.getData(SPEEDUP,false);
         this.data[BIG_OBST] = UserData.instance.getData(BIG_OBST,false);
         this.data[SM_OBST] = UserData.instance.getData(SM_OBST,false);
         this.data[SHTORM] = UserData.instance.getData(SHTORM,false);
         this.data[CONTROL] = UserData.instance.getData(CONTROL,false);
         this.data[BOOSTERS] = UserData.instance.getData(BOOSTERS,false);
         this.data[SM_UFO] = UserData.instance.getData(SM_UFO,false);
         this.data[BIG_UFO] = UserData.instance.getData(BIG_UFO,false);
      }
   }
}

