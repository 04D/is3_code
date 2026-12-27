package info.parts
{
   public class PartStats
   {
      
      public static const IMG_TYPE:String = "img_type";
      
      public static const MONEY_NUM:String = "money_num";
      
      public static const MONEY_2:String = "money_2";
      
      public static const MONEY_3:String = "money_3";
      
      public static const MONEY_4:String = "money_4";
      
      public static const MONEY_5:String = "money_5";
      
      public static const MONEY:String = "money";
      
      public static const GATES_CH:String = "gates_ch";
      
      public static const OBST_CH:String = "obst_ch";
      
      public static const OBST_CH_IN:String = "obst_ch_in";
      
      public static const UFO_CH:String = "ufo_ch";
      
      public static const WIND_RES:String = "wind_res";
      
      public static const FUEL_CH:String = "fuel_ch";
      
      public static const BFUEL_CH:String = "bfuel_ch";
      
      public static const GIFT_CH:String = "gift_ch";
      
      public static const SHTORM_CH:String = "shtorm_ch";
      
      public static const SLOTS:String = "slots";
      
      public static const MAX_SLOTS:String = "max_slots";
      
      public static const WEIGHT:String = "weight";
      
      public static const HP:String = "hp";
      
      public static const HP_MOD:String = "hp_mod";
      
      public static const ARMOR:String = "armor";
      
      public static const MANUER:String = "manuer";
      
      public static const POWER:String = "power";
      
      public static const FUEL:String = "fuel";
      
      public static const FUEL_COST:String = "fuel_cost";
      
      public static const FUEL_MOD:String = "fuel_mod";
      
      public static const B_POWER:String = "b_power";
      
      public static const B_FUEL:String = "b_fuel";
      
      public static const B_FUEL_COST:String = "b_fuel_cost";
      
      public static const H_POWER:String = "h_power";
      
      public static const H_FUEL:String = "h_fuel";
      
      public static const HEAT:String = "heat";
      
      public static const BOOSTER_MOD:String = "booster_mod";
      
      public static const BOOSTER_FOR_HP:String = "boost_for_hp";
      
      public static const GATHER:String = "gather";
      
      public static const GATHER_POWER:String = "gather_power";
      
      public static const GATHER_MOD:String = "gather_mod";
      
      public static const GATHER_F:String = "gather_f";
      
      public static const GATHER_F_POWER:String = "gather_f_power";
      
      public static const SOLAR:String = "space_cost";
      
      public static const AIR_RESIST:String = "air_resist";
      
      public static const SHOCK_RESIST:String = "shock_resist";
      
      public static const WEIGHT_MOD:String = "weight_mod";
      
      public static const RADAR:String = "radar";
      
      public static const BTN_BOOST:String = "btn_boost";
      
      public static const DMG_TO_FUEL:String = "dmg_to_fuel";
      
      public static const AUTO_REP:String = "auto_rep";
      
      public static const REFUELING:String = "refueling";
      
      public static const B_REFUELING:String = "b_refueling";
      
      public static const BOOST_REFUEL:String = "boost_refuel";
      
      public static const REPAIR:String = "repair";
      
      public static const DISCOUNT:String = "discount";
      
      public static const SPEED_UP:String = "speedup";
      
      public static const SPEED_UP_FC:String = "speedupFC";
      
      public static const UFO:String = "ufo";
      
      public static const UFO_REWARD:String = "ufo_rew";
      
      public static const POWER_MODE:String = "power_mode";
      
      public static const UFO_DMG:String = "ufo_dmg";
      
      public static const ALLY_DMG:String = "ally_dmg";
      
      public static const MONEY_FOR_GIFT:String = "money_for_gift";
      
      public function PartStats()
      {
         super();
      }
      
      public static function getDescription(param1:String, param2:Number) : String
      {
         var _loc3_:String = null;
         var _loc4_:String = "#7BBD77";
         var _loc5_:String = "#EAA3A5";
         var _loc6_:String = "+";
         if(param2 > 0)
         {
            _loc3_ = _loc4_;
         }
         else
         {
            _loc3_ = _loc5_;
            _loc6_ = "";
         }
         switch(param1)
         {
            case BTN_BOOST:
               return "Speed up";
            case SLOTS:
               return "Slots required " + String(param2);
            case MAX_SLOTS:
               return "Max Slots +" + String(param2);
            case WEIGHT:
               return "Weight +" + String(param2) + "</font>";
            case HP:
               return "<font color=\'" + _loc3_ + "\'>HP " + _loc6_ + String(param2) + "</font>";
            case ARMOR:
               return "<font color=\'" + _loc3_ + "\'>Armor " + _loc6_ + String(param2) + "</font>";
            case MANUER:
               return "<font color=\'" + _loc3_ + "\'>Maneuver " + _loc6_ + String(param2) + "</font>";
            case POWER:
               return "<font color=\'" + _loc3_ + "\'>Power " + _loc6_ + String(param2) + "</font>";
            case FUEL:
               return "<font color=\'" + _loc3_ + "\'>Fuel " + _loc6_ + String(param2) + "</font>";
            case FUEL_COST:
               if(param2 > 0)
               {
                  return "<font color=\'" + _loc4_ + "\'>" + s(param2,5,"-","+") + "fuel consumption</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>" + s(param2,5,"-","+") + "fuel consumption</font>";
            case B_POWER:
               return "<font color=\'" + _loc3_ + "\'>Boosters\' power " + _loc6_ + String(param2) + "</font>";
            case B_FUEL:
               return "<font color=\'" + _loc3_ + "\'>Booster\'s fuel " + _loc6_ + String(param2) + "</font>";
            case B_FUEL_COST:
               if(param2 > 0)
               {
                  return "<font color=\'" + _loc4_ + "\'>" + s(param2,5,"-","+") + "boosters\' fuel consumption</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>" + s(param2,5,"-","+") + "boosters\' fuel consumption</font>";
            case H_POWER:
               return "<font color=\'" + _loc3_ + "\'>Head\'s power " + _loc6_ + String(param2) + "</font>";
            case H_FUEL:
               return "<font color=\'" + _loc3_ + "\'>Head\'s fuel " + _loc6_ + String(param2) + "</font>";
            case HEAT:
               return "Heating time: " + String(int(100 * param2 / 30) / 100) + " seconds";
            case BOOSTER_MOD:
               if(param2 > 0)
               {
                  return "<font color=\'" + _loc4_ + "\'>Increase boosters\' stats</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>Decrease boosters\' stats</font>";
            case GATHER:
               return "<font color=\'" + _loc3_ + "\'>Gather radius " + _loc6_ + String(param2) + "</font>";
            case GATHER_POWER:
               return "<font color=\'" + _loc3_ + "\'>Gather power " + _loc6_ + String(param2) + "</font>";
            case GATHER_MOD:
               return "<font color=\'" + _loc4_ + "\'>Improove gathering</font>";
            case SOLAR:
               return "<font color=\'" + _loc4_ + "\'>Decrease fuel cost in Space</font>";
            case AIR_RESIST:
               return "<font color=\'" + _loc4_ + "\'>" + s(param2,4,"-","+") + "Air resistance</font>";
            case WIND_RES:
               if(param2 < 0)
               {
                  return "<font color=\'" + _loc5_ + "\'>Wind resistance " + String(param2) + "</font>";
               }
               return "<font color=\'" + _loc4_ + "\'>Wind resistance +" + String(param2) + "</font>";
            case SHOCK_RESIST:
               if(param2 > 0)
               {
                  return "<font color=\'" + _loc4_ + "\'>" + s(param2,10,"+","-") + "Shock resistance</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>" + s(param2,10,"+","-") + "Shock resistance</font>";
            case MONEY:
               return "<font color=\'" + _loc4_ + "\'>" + s(param2,10,"+","-") + "Height sweets bonus</font>";
            case WEIGHT_MOD:
               if(param2 < 0)
               {
                  return "<font color=\'" + _loc4_ + "\'>Weight " + String(param2 * 100) + "%</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>Weight +" + String(param2 * 100) + "%</font>";
            case UFO:
               return "Destroy UFOs on hit";
            case UFO_REWARD:
               return "Grant you $" + String(param2) + " for each UFO you hit";
            case RADAR:
               return "Radar power: " + String(param2);
            case AUTO_REP:
               return "<font color=\'" + _loc3_ + "\'>Auto repair +" + String(param2) + "</font>";
            case FUEL_MOD:
               if(param2 > 1)
               {
                  return "<font color=\'" + _loc4_ + "\'>Fuel +" + String(int((param2 - 1) * 100)) + "%</font>";
               }
               return "<font color=\'" + _loc5_ + "\'>Fuel " + String(int((1 - param2) * 100)) + "%</font>";
            case HP_MOD:
               return "<font color=\'" + _loc5_ + "\'>Decrease HP</font>";
            case DMG_TO_FUEL:
               return "";
            case BOOST_REFUEL:
               return "<font color=\'" + _loc4_ + "\'>Restore booster\'s fuel when pick up fuel</font>";
            case REFUELING:
               return "<font color=\'" + _loc4_ + "\'>Pick up more fuel</font>";
            case REPAIR:
               return "<font color=\'" + _loc4_ + "\'>Repair kits give more</font>";
            case DISCOUNT:
               return "<font color=\'" + _loc3_ + "\'>Shop discount: " + String(param2) + "%</font>";
            case SPEED_UP:
               return "<font color=\'" + _loc4_ + "\'>Increase boost from speed gates</font>";
            case POWER_MODE:
               return "";
            case SPEED_UP_FC:
               return "<font color=\'" + _loc4_ + "\'>Decreas fuel consumption while accelerated by speed gates</font>";
            case UFO_DMG:
               return "<font color=\'" + _loc4_ + "\'>Doubles the damage to UFO</font>";
            default:
               return "";
         }
      }
      
      public static function s(param1:int, param2:int, param3:String, param4:String) : String
      {
         var _loc5_:String = "";
         if(param1 > 0)
         {
            while(param1 / param2 > 0)
            {
               param1 -= param2;
               _loc5_ += param3;
            }
         }
         else
         {
            while(param1 / param2 < 0)
            {
               param1 += param2;
               _loc5_ += param4;
            }
         }
         return _loc5_;
      }
   }
}

