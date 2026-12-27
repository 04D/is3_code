package sounds
{
   import com.bglabs.engine.sound.SoundManager;
   import lib.sounds.BuySnd;
   import lib.sounds.ClickBtnSnd;
   import lib.sounds.NoMoneySnd;
   import upg_ach_game.BaseSounds;
   
   public class Sounds extends BaseSounds
   {
      
      public function Sounds()
      {
         super();
      }
      
      override public function buttonClick() : void
      {
         SoundManager.instance.add(new ClickBtnSnd(),SoundManager.SFX);
      }
      
      override public function buyClick() : void
      {
         SoundManager.instance.add(new BuySnd(),SoundManager.SFX);
      }
      
      override public function noMoneyBuyClick() : void
      {
         SoundManager.instance.add(new NoMoneySnd(),SoundManager.SFX);
      }
   }
}

