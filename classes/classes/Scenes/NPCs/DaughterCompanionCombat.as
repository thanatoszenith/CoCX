package classes.Scenes.NPCs
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Scenes.Combat.BaseCombatContent;
   import classes.Scenes.SceneLib;

   /** Combat actions for the daughters while they occupy the family companion slot. */
   public class DaughterCompanionCombat extends BaseCombatContent
   {
      private var round:int = 0;
      private var burnTurns:int = 0;

      public function DaughterCompanionCombat()
      {
         super();
      }

      public function resetForBattle() : void
      {
         this.round = 0;
         this.burnTurns = 0;
      }

      private function stillFighting() : Boolean
      {
         return monster != null && monster.HP > monster.minHP();
      }

      private function hit(power:Number, type:String) : Number
      {
         if(!this.stillFighting() || power <= 0 || isNaN(power))
         {
            return 0;
         }
         var damage:Number = power;
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2)
         {
            damage *= 1.1;
         }
         damage /= Math.max(1,monster.damageReductionBasedOnDifficulty());
         if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] > 0)
         {
            damage *= combat.doDamageAscensionModifer();
         }
         damage /= Math.max(1,monster.statusEffectv1(StatusEffects.TranscendentSoulField));
         damage /= Math.max(1,monster.statusEffectv1(StatusEffects.ATranscendentSoulField));
         damage *= Math.max(0,1 - monster.statusEffectv2(StatusEffects.DefendMonsterVer));
         var healthBefore:Number = monster.HP;
         if(type == "phys")
         {
            if(monster.hasPerk(PerkLib.EnemyGhostType) || monster.hasPerk(PerkLib.PhysicalDamageResistance))
            {
               return 0;
            }
            // Nightglass Feint penetrates half the target's armor, but not physical resistance.
            damage *= Math.max(0.2,1 - (monster.armorDef * 0.5 + monster.resPhysicalStat.value) / 100);
            if(monster.hasStatusEffect(StatusEffects.IceArmor))
            {
               damage *= 0.1;
            }
            monster.takePhysDamage(Math.max(0,monster.doDamageBefore(Math.round(damage))));
         }
         else
         {
            damage *= monster.damageMagicalPercent() / 100;
            switch(type)
            {
               case "magic":
                  monster.takeMagicDamage(Math.max(0,monster.doMagicDamageBefore(Math.round(damage))));
                  break;
               case "fire":
                  damage *= monster.damageFirePercent() / 100;
                  if(monster.hasPerk(PerkLib.FireNature))
                  {
                     damage *= 0.5;
                  }
                  monster.takeFireDamage(Math.max(0,monster.doFireDamageBefore(Math.round(damage))));
                  break;
               case "ice":
                  damage *= monster.damageIcePercent() / 100;
                  if(monster.hasPerk(PerkLib.IceNature))
                  {
                     damage *= 0.5;
                  }
                  monster.takeIceDamage(Math.max(0,monster.doIceDamageBefore(Math.round(damage))));
                  break;
               case "acid":
                  damage *= monster.damageAcidPercent() / 100;
                  if(monster.hasPerk(PerkLib.AcidNature))
                  {
                     damage *= 0.5;
                  }
                  monster.takeAcidDamage(Math.max(0,monster.doAcidDamageBefore(Math.round(damage))));
            }
         }
         return Math.max(0,Math.round(healthBefore - Math.max(monster.HP,monster.minHP())));
      }

      private function healAndCleanse() : void
      {
         var amount:Number = Math.round(pc.HPChange(Math.round(player.maxHP() * 0.1),false,false));
         var removed:Boolean = false;
         var statuses:Array = [StatusEffects.Blind,StatusEffects.Poison,StatusEffects.PoisonDoT,StatusEffects.PoisonDoTH,StatusEffects.BurnDoT,StatusEffects.IzmaBleed];
         for each(var status:StatusEffectType in statuses)
         {
            if(player.hasStatusEffect(status))
            {
               player.removeStatusEffect(status);
               removed = true;
               break;
            }
         }
         if(amount > 0)
         {
            outputText("Seraphine's light restores " + amount + " health. ");
         }
         if(removed)
         {
            outputText("The light clears a lingering condition. ");
         }
      }

      public function performTurn() : void
      {
         if(!SceneLib.zenniScene.familyCompanionAlive() || !this.stillFighting() || monster is ZenniBoss)
         {
            return;
         }
         var id:int = SceneLib.zenniScene.activeFamilyCompanionId();
         var profile:Object = SceneLib.zenniScene.familyCompanionProfile(id);
         if(profile == null)
         {
            return;
         }
         ++this.round;
         var damage:Number = 0;
         switch(id)
         {
            case 2:
               outputText("Seraphine traces Luminous Accord in the air. ");
               damage += this.hit(Number(profile.wis) * 0.26,"magic");
               if((this.round - 1) % 5 == 0)
               {
                  this.healAndCleanse();
               }
               break;
            case 3:
               outputText("Vespera uses Nightglass Feint to slip through the enemy's guard and strike from its blind side. ");
               damage += this.hit((Number(profile.str) + Number(profile.weapon)) * 0.2,"phys");
               if((this.round - 1) % 4 == 0 && this.stillFighting())
               {
                  var feintSlow:Number = Math.round(Math.min(Number(profile.spe) * 0.2,monster.spe * 0.25));
                  monster.buff("VesperaNightglass").withText("Nightglass Feint").addSpe(-feintSlow).combatTemporary(2);
                  outputText("The feint throws off its timing. ");
               }
               break;
            case 4:
               var firePower:Number = (Number(profile.str) + Number(profile.weapon)) * 0.25 + Number(profile.inte) * 0.12;
               if(this.burnTurns > 0)
               {
                  --this.burnTurns;
                  outputText("Cindra's lingering flame flares. ");
                  damage += this.hit(firePower * 0.6,"fire");
               }
               if(this.stillFighting())
               {
                  outputText("Cindra drives Cindermaw Rush, a short, controlled burst of flame, across the target. ");
                  var fireHit:Number = this.hit(firePower,"fire");
                  damage += fireHit;
                  if(fireHit > 0 && this.stillFighting() && (this.round - 1) % 4 == 0)
                  {
                     this.burnTurns = 2;
                     outputText("The heat keeps biting after the flame passes. ");
                  }
               }
               break;
            case 5:
               outputText("Frostwhisper draws Stillwinter Seal around the enemy's feet. ");
               damage += this.hit(Number(profile.wis) * 0.23,"ice");
               if(this.stillFighting() && (this.round - 1) % 5 == 0)
               {
                  var frostSlow:Number = Math.round(Math.min(Number(profile.spe) * 0.25,monster.spe * 0.3));
                  monster.buff("FrostwhisperStillwinter").withText("Stillwinter Seal").addSpe(-frostSlow).combatTemporary(2);
                  flags[kFLAGS.ZENNI_PARTY_GUARD] = 2;
                  outputText("Its next movements slow, while a veil of ice turns aside the next two guarded blows. ");
               }
         }
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 && int(flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS]) > 0 && this.round % 3 == 0 && this.stillFighting())
         {
            outputText("A measured alchemical pulse follows the attack, the first practical result of Zenni's continuing study. ");
            damage += this.hit(Number(profile.inte) * 0.12,"acid");
         }
         if(damage > 0)
         {
            outputText(String(profile.name) + " deals " + damage + " damage. ");
         }
         outputText("\n\n");
      }
   }
}
