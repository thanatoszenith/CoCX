package classes.Scenes.NPCs
{
   import classes.*;
   import classes.Scenes.SceneLib;

   /** A reusable scout / depot enforcer for the Zenni Cliffs side campaign. */
   public class ClaimantOpponent extends Monster
   {
      private var enforcer:Boolean;
      private var round:int = 0;

      public function ClaimantOpponent(param1:Boolean)
      {
         super();
         this.enforcer = param1;
         this.a = "the ";
         this.short = param1 ? "claimant enforcer" : "claimant scout";
         this.imageName = "goblin";
         this.long = param1 ? "A claimant's hired enforcer plants a hooked polearm between you and the water-rights register. The contract is wrapped around one wrist; the other hand keeps a knife ready." : "A claimant's scout blocks the cliff path and reaches for an alarm line. A narrow blade and a reinforced leather coat suggest this is meant to be a quick job.";
         this.tallness = 72;
         this.initGenderless();
         this.createBreastRow(0);
         this.weaponName = param1 ? "hooked polearm" : "short blade";
         this.weaponVerb = param1 ? "hooks" : "slashes";
         this.level = Math.max(70,Math.floor(player.level));
         var scale:Number = Math.min(2,1 + 0.0125 * Math.max(0,this.level - 70));
         var base:Number = param1 ? 1 : 0.78;
         initStrTouSpeInte(Math.round(690 * scale * base),Math.round(760 * scale * base),Math.round(590 * scale * base),Math.round(460 * scale * base));
         initWisLibSensCor(Math.round(420 * scale * base),50,50,50);
         this.weaponAttack = Math.round((param1 ? 660 : 470) * scale);
         this.armorName = param1 ? "layered brigandine" : "reinforced leather";
         this.armorDef = Math.round((param1 ? 640 : 440) * scale);
         this.armorMDef = Math.round((param1 ? 420 : 300) * scale);
         this.bonusHP = Math.round((param1 ? 12500 : 7200) * scale);
         this.gems = 0;
         this.drop = NO_DROP;
         this.createPerk(PerkLib.EnemyBossType,0,0,0,0);
         checkMonster();
      }

      override protected function performCombatAction() : void
      {
         ++this.round;
         var damage:Number;
         if(this.enforcer && this.round % 3 == 0)
         {
            damage = Math.round((this.str + this.weaponAttack) * 0.16);
            outputText("The claimant enforcer drives the hook toward your guard and wrenches the polearm sideways. ");
         }
         else
         {
            damage = Math.round((this.str + this.weaponAttack) * (this.enforcer ? 0.12 : 0.1));
            outputText(this.enforcer ? "The enforcer advances behind the polearm and sweeps it in a low arc. " : "The scout makes one quick, desperate cut. ");
         }
         if(this.attackSucceeded()) player.takePhysDamage(damage,true);
      }

      override public function defeated(param1:Boolean) : void
      {
         SceneLib.zenniScene.afterClaimantVictory(this.enforcer);
      }

      override public function won(param1:Boolean, param2:Boolean) : void
      {
         SceneLib.zenniScene.afterClaimantDefeat(this.enforcer,param1);
      }
   }
}
