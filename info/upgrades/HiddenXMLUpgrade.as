package info.upgrades
{
   import com.bglabs.data.UserData;
   import com.bglabs.data.XMLData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import info.RocketInfo;
   import info.unlocks.misc.UnlockableData;
   
   public class HiddenXMLUpgrade extends XMLUpgrade
   {
      
      public var hidden:Boolean;
      
      public var statName:String;
      
      public function HiddenXMLUpgrade()
      {
         super();
      }
      
      public static function create(param1:XMLData) : HiddenXMLUpgrade
      {
         var _loc2_:HiddenXMLUpgrade = new HiddenXMLUpgrade();
         _loc2_.initFromXML(param1);
         return _loc2_;
      }
      
      override protected function initFromXML(param1:XMLData) : void
      {
         super.initFromXML(param1);
         this.statName = param1.getParam("hidden","_");
         if(this.statName == "_")
         {
         }
         RocketInfo.info.unlocks.registerUnlockable(this.statName,new UnlockableData(UnlockableData.UPGR,this));
      }
      
      override public function save() : void
      {
         super.save();
         UserData.instance.setData("_h" + _name,this.hidden);
      }
      
      override public function load() : void
      {
         super.load();
         this.hidden = UserData.instance.getData("_h" + _name,true);
      }
      
      override public function activate(param1:DisplayObjectContainer, param2:Function = null) : void
      {
         super.activate(param1,param2);
         if(!RocketInfo.info.unlocks.isLocked(this.statName))
         {
            this.hidden = false;
         }
         var _loc3_:MovieClip = MovieClip(param1.getChildByName(_name + "_h"));
         if(_loc3_)
         {
            _loc3_.visible = this.hidden;
            _image.visible = !this.hidden;
         }
      }
   }
}

