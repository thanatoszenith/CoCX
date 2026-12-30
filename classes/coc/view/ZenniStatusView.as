package coc.view
{
   import classes.CoC;
   import classes.Scenes.SceneLib;
   
   public class ZenniStatusView extends Block
   {
      
      private var hpBar:StatBar;
      
      public function ZenniStatusView()
      {
         super({
            "x":MainView.STATBAR_X,
            "y":MainView.STATBAR_BOTTOM - 29,
            "width":MainView.STATBAR_W,
            "height":28
         });
         this.hpBar = new StatBar({
            "width":MainView.STATBAR_W - 4,
            "height":26,
            "statName":"Family HP:",
            "showMax":true,
            "animate":false,
            "arrowStyle":"small",
            "barColor":"#00a000",
            "bgColor":"#ff0000",
            "barAlpha":0.6,
            "labelFontSz":15,
            "valueFontSz":17
         });
         addElement(this.hpBar);
         mouseEnabled = false;
         mouseChildren = false;
         visible = false;
      }
      
      public function refresh() : void
      {
         if(!CoC.instance || !CoC.instance.player || !SceneLib.zenniScene)
         {
            visible = false;
            return;
         }
         visible = SceneLib.zenniScene.hasActiveFamilyCompanion();
         if(!visible)
         {
            return;
         }
         this.hpBar.maxValue = SceneLib.zenniScene.familyCompanionMaxHP();
         this.hpBar.value = SceneLib.zenniScene.familyCompanionHP();
         var companionName:String = SceneLib.zenniScene.activeFamilyCompanionName();
         this.hpBar.statName = companionName + (this.hpBar.value > 0 ? " HP:" : " (down):");
      }
   }
}

