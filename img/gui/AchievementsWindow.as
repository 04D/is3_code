package img.gui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import img.ach.AceIAchImg;
   import img.ach.AceIIAchImg;
   import img.ach.AceIIIAchImg;
   import img.ach.AceIVAchImg;
   import img.ach.AceVAchImg;
   import img.ach.AgileIAchImg;
   import img.ach.AgileIIAchImg;
   import img.ach.AgileIIIAchImg;
   import img.ach.AltitudeIAchImg;
   import img.ach.BodiesAchImg;
   import img.ach.BoostersAchImg;
   import img.ach.CompleteAchImg;
   import img.ach.EnginesAchImg;
   import img.ach.ExpensiveIAchImg;
   import img.ach.ExpensiveIIAchImg;
   import img.ach.ExpensiveIIIAchImg;
   import img.ach.FinsAchImg;
   import img.ach.FirstStepsAchImg;
   import img.ach.GathererIAchImg;
   import img.ach.GathererIIAchImg;
   import img.ach.GathererIIIAchImg;
   import img.ach.GiftsIAchImg;
   import img.ach.GiftsIIAchImg;
   import img.ach.GiftsIIIAchImg;
   import img.ach.GiftsIVAchImg;
   import img.ach.GoodWeatherAchImg;
   import img.ach.HeadsAchImg;
   import img.ach.MiscAchImg;
   import img.ach.MissonAchImg;
   import img.ach.RefuelingIAchImg;
   import img.ach.RefuelingIIAchImg;
   import img.ach.RefuelingIIIAchImg;
   import img.ach.RepairIAchImg;
   import img.ach.SpeedIAchImg;
   import img.ach.SpeedIIAchImg;
   import img.ach.SpeedIIIAchImg;
   import img.ach.SpeedIVAchImg;
   import img.ach.StealAchImg;
   import img.ach.SweetsIAchImg;
   import img.ach.SweetsIIAchImg;
   import img.ach.SweetsIIIAchImg;
   import img.ach.SweetsIVAchImg;
   import img.ach.SweetsVAchImg;
   import img.ach.UFODestroyerAch;
   import img.ach.UpAchImg;
   import img.ach.WreckerIAchImg;
   import img.ach.WreckerIIAchImg;
   import img.ach.flGiftsAchImg;
   import img.ach.flMoneyAchImg;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1603")]
   public dynamic class AchievementsWindow extends MovieClip
   {
      
      public var upgrBtn:SimpleButton;
      
      public var statistick:MovieClip;
      
      public var statsBtn:SimpleButton;
      
      public var ach_sweets5:SweetsVAchImg;
      
      public var ach_ufoDestr2:UFODestroyerAch;
      
      public var ach_speed4:SpeedIVAchImg;
      
      public var ach_complete:CompleteAchImg;
      
      public var ach_altitude8:AltitudeIAchImg;
      
      public var ach_fisrt_steps:FirstStepsAchImg;
      
      public var ach_up1:UpAchImg;
      
      public var ach_mission1:MissonAchImg;
      
      public var ach_sweets4:SweetsIVAchImg;
      
      public var ach_up2:UpAchImg;
      
      public var ach_up3:UpAchImg;
      
      public var ach_speed1:SpeedIAchImg;
      
      public var soundBtn:MovieClip;
      
      public var ach_up4:UpAchImg;
      
      public var ach_refueling3:RefuelingIIIAchImg;
      
      public var ach_steal1:StealAchImg;
      
      public var ach_sweets1:SweetsIAchImg;
      
      public var sponsorLogo:SimpleButton;
      
      public var ach_fins:FinsAchImg;
      
      public var ach_refueling2:RefuelingIIAchImg;
      
      public var ach_speed3:SpeedIIIAchImg;
      
      public var ach_ace4:AceIVAchImg;
      
      public var descriptionPanel:DescriptionPanelAchImg;
      
      public var ach_refueling1:RefuelingIAchImg;
      
      public var ach_steal3:StealAchImg;
      
      public var ach_sweets3:SweetsIIIAchImg;
      
      public var ach_speed2:SpeedIIAchImg;
      
      public var ach_ace5:AceVAchImg;
      
      public var musicBtn:MovieClip;
      
      public var ach_flGifts4:flGiftsAchImg;
      
      public var ach_steal2:StealAchImg;
      
      public var ach_sweets2:SweetsIIAchImg;
      
      public var ach_agile1:AgileIAchImg;
      
      public var ach_ace2:AceIIAchImg;
      
      public var ach_flMoney4:flMoneyAchImg;
      
      public var ach_gifts4:GiftsIVAchImg;
      
      public var ach_ace3:AceIIIAchImg;
      
      public var ach_bodies:BodiesAchImg;
      
      public var ach_expensive3:ExpensiveIIIAchImg;
      
      public var ach_flGifts2:flGiftsAchImg;
      
      public var ach_flMoney5:flMoneyAchImg;
      
      public var ach_wrecker2:WreckerIIAchImg;
      
      public var ach_agile3:AgileIIIAchImg;
      
      public var ach_altitude1:AltitudeIAchImg;
      
      public var ach_expensive2:ExpensiveIIAchImg;
      
      public var ach_flGifts3:flGiftsAchImg;
      
      public var ach_flMoney2:flMoneyAchImg;
      
      public var ach_repair1:RepairIAchImg;
      
      public var ach_wrecker1:WreckerIAchImg;
      
      public var ach_agile2:AgileIIAchImg;
      
      public var ach_ace1:AceIAchImg;
      
      public var ach_altitude2:AltitudeIAchImg;
      
      public var ach_expensive1:ExpensiveIAchImg;
      
      public var ach_mission6:MissonAchImg;
      
      public var ach_flMoney3:flMoneyAchImg;
      
      public var ach_gifts1:GiftsIAchImg;
      
      public var ach_goodweather2:GoodWeatherAchImg;
      
      public var ach_altitude3:AltitudeIAchImg;
      
      public var ach_flGifts1:flGiftsAchImg;
      
      public var ach_goodweather3:GoodWeatherAchImg;
      
      public var ach_altitude4:AltitudeIAchImg;
      
      public var ach_boosters:BoostersAchImg;
      
      public var ach_engines:EnginesAchImg;
      
      public var ach_mission4:MissonAchImg;
      
      public var ach_flMoney1:flMoneyAchImg;
      
      public var ach_gatherer2:GathererIIAchImg;
      
      public var ach_gifts3:GiftsIIIAchImg;
      
      public var ach_altitude5:AltitudeIAchImg;
      
      public var ach_misc:MiscAchImg;
      
      public var ach_mission5:MissonAchImg;
      
      public var ach_gatherer3:GathererIIIAchImg;
      
      public var ach_gifts2:GiftsIIAchImg;
      
      public var ach_goodweather1:GoodWeatherAchImg;
      
      public var ach_altitude6:AltitudeIAchImg;
      
      public var ach_mission2:MissonAchImg;
      
      public var ach_altitude7:AltitudeIAchImg;
      
      public var moreGamesBtn:SimpleButton;
      
      public var ach_heads:HeadsAchImg;
      
      public var ach_mission3:MissonAchImg;
      
      public var ach_gatherer1:GathererIAchImg;
      
      public var ach_ufoDestr1:UFODestroyerAch;
      
      public function AchievementsWindow()
      {
         super();
      }
   }
}

