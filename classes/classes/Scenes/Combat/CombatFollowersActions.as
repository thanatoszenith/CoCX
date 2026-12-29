package classes.Scenes.Combat
{
   import classes.GlobalFlags.kFLAGS;
   import classes.IMutations.IMutationsLib;
   import classes.PerkLib;
   import classes.Races;
   import classes.Scenes.NPCs.ZenniBoss;
   import classes.Scenes.SceneLib;
   import classes.StatusEffects;
   import classes.StatusEffects.VampireThirstEffect;
   
   public class CombatFollowersActions extends BaseCombatContent
   {
      
      public function CombatFollowersActions()
      {
         super();
      }
      
      public function increasedEfficiencyOfAttacks() : Number
      {
         var _loc2_:Number = NaN;
         var _loc1_:Number = 1;
         if(player.hasPerk(PerkLib.Motivation))
         {
            _loc1_ += 1;
         }
         if(player.hasPerk(PerkLib.MotivationEx))
         {
            if(player.level >= 9)
            {
               _loc1_ += 1.5;
            }
            if(player.level >= 24)
            {
               _loc1_ += 1.5;
            }
            if(player.level >= 54)
            {
               _loc1_ += 1.5;
            }
            if(player.level >= 78)
            {
               _loc1_ += 1.5;
            }
         }
         if(player.hasPerk(PerkLib.MotivationSu))
         {
            _loc1_ *= 5;
         }
         if(player.hasPerk(PerkLib.CommandingTone))
         {
            _loc1_ += 0.1;
         }
         if(player.hasPerk(PerkLib.DiaphragmControl))
         {
            _loc1_ += 0.1;
         }
         if(player.hasPerk(PerkLib.VocalTactician))
         {
            _loc1_ += 0.15;
         }
         if(this.pointsToHouseMareth() >= 3)
         {
            _loc1_ *= 2;
         }
         if(player.hasPerk(PerkLib.MeltingPot) && monster.monsterIsAcidBurned())
         {
            _loc1_ *= 1.3;
         }
         if(player.hasPerk(PerkLib.BasicLeadership))
         {
            _loc2_ = 1;
            if(player.hasPerk(PerkLib.IntermediateLeadership))
            {
               _loc2_ += 2;
            }
            if(player.hasPerk(PerkLib.AdvancedLeadership))
            {
               _loc2_ += 3;
            }
            _loc1_ *= 1 + 0.01 * _loc2_ * player.level;
         }
         return _loc1_;
      }
      
      private function pointsToHouseMareth() : Number
      {
         var _loc1_:Number = 0;
         if(player.hasPerk(PerkLib.Motivation))
         {
            _loc1_ += 1;
         }
         if(player.hasPerk(PerkLib.MotivationEx))
         {
            _loc1_ += 2;
         }
         if(player.hasPerk(PerkLib.DiaphragmControl))
         {
            _loc1_ += 1;
         }
         if(player.hasPerk(PerkLib.VocalTactician))
         {
            _loc1_ += 2;
         }
         return _loc1_;
      }
      
      private function downTo01Idle() : Boolean
      {
         if(this.pointsToHouseMareth() >= 2)
         {
            return true;
         }
         return false;
      }
      
      private function downTo20Idle() : Boolean
      {
         if(this.pointsToHouseMareth() >= 1)
         {
            return true;
         }
         return false;
      }
      
      public function zenniCombatActions() : void
      {
         if(monster is ZenniBoss || !SceneLib.zenniScene.isTraveling() || !SceneLib.zenniScene.partyAlive())
         {
            return;
         }
         SceneLib.zenniScene.performCompanionCombat();
      }
      
      public function neisaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerNeisa) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.neisaCombatActions0();
               }
               else
               {
                  if(_loc1_ < 5)
                  {
                     this.neisaCombatActions1();
                  }
                  if(_loc1_ >= 5 && _loc1_ < 10)
                  {
                     this.neisaCombatActions2();
                  }
                  if(_loc1_ >= 10)
                  {
                     if(monster.monsterIsStunned())
                     {
                        this.neisaCombatActions1();
                     }
                     else if(_loc1_ < 15)
                     {
                        this.neisaCombatActions3();
                     }
                     else
                     {
                        this.neisaCombatActions4();
                     }
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.neisaCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 9)
               {
                  this.neisaCombatActions1();
               }
               if(_loc1_ >= 9 && _loc1_ < 14)
               {
                  this.neisaCombatActions2();
               }
               if(_loc1_ >= 14)
               {
                  if(monster.monsterIsStunned())
                  {
                     this.neisaCombatActions1();
                  }
                  else if(_loc1_ < 18)
                  {
                     this.neisaCombatActions3();
                  }
                  else
                  {
                     this.neisaCombatActions4();
                  }
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.neisaCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 13)
               {
                  this.neisaCombatActions1();
               }
               if(_loc1_ >= 13 && _loc1_ < 16)
               {
                  this.neisaCombatActions2();
               }
               if(_loc1_ >= 16)
               {
                  if(monster.monsterIsStunned())
                  {
                     this.neisaCombatActions1();
                  }
                  else if(_loc1_ < 19)
                  {
                     this.neisaCombatActions3();
                  }
                  else
                  {
                     this.neisaCombatActions4();
                  }
               }
            }
         }
         else
         {
            outputText("Neisa steps forward, shield at the ready in order to defend you.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerNeisa,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Neisa" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Neisa" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Neisa" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function neisaCombatActions0() : void
      {
         outputText("Neisa looks for an opening in the battle.\n\n");
      }
      
      public function neisaCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerNeisa);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerNeisa);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Neisa slashes at [themonster] with her sword. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function neisaCombatActions2() : void
      {
         outputText("Neisa moves in front of you, deflecting the opponent’s attacks with her shield in order to assist your own defence.\n\n");
         player.createStatusEffect(StatusEffects.CompBoostingPCArmorValue,0,0,0,0);
      }
      
      public function neisaCombatActions3() : void
      {
         outputText("Neisa smashes her shield on [themonster]’s head, stunning it.\n\n");
         monster.createStatusEffect(StatusEffects.Stunned,3,0,0,0);
      }
      
      public function neisaCombatActions4() : void
      {
         outputText("Neisa viciously rams her shield on [themonster], dazing it.\n\n");
         monster.createStatusEffect(StatusEffects.Stunned,6,0,0,0);
      }
      
      public function dianaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerDiana) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerDiana,4,1);
         }
      }
      
      public function dianaCombatActions0() : void
      {
      }
      
      public function dianaCombatActions1() : void
      {
      }
      
      public function dianaCombatActions2() : void
      {
      }
      
      public function dianaCombatActions3() : void
      {
      }
      
      public function nadiaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerNadia) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.neisaCombatActions0();
               }
               else if(!player.hasStatusEffect(StatusEffects.TearsOfDenial))
               {
                  this.nadiaCombatActions3();
               }
               else if(player.statStore.hasBuff("Weakened") || player.statStore.hasBuff("Drained") || CombatAbilities.Cure.curableDebuffs())
               {
                  this.nadiaCombatActions2();
               }
               else if(player.HP < player.maxOverHP())
               {
                  this.nadiaCombatActions1();
               }
               else
               {
                  this.nadiaCombatActions4();
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.nadiaCombatActions0();
               }
               else if(!player.hasStatusEffect(StatusEffects.TearsOfDenial))
               {
                  this.nadiaCombatActions3();
               }
               else if(player.statStore.hasBuff("Weakened") || player.statStore.hasBuff("Drained") || CombatAbilities.Cure.curableDebuffs())
               {
                  this.nadiaCombatActions2();
               }
               else if(player.HP < player.maxOverHP())
               {
                  this.nadiaCombatActions1();
               }
               else
               {
                  this.nadiaCombatActions4();
               }
            }
            else if(_loc1_ < 10)
            {
               this.nadiaCombatActions0();
            }
            else if(!player.hasStatusEffect(StatusEffects.TearsOfDenial))
            {
               this.nadiaCombatActions3();
            }
            else if(player.statStore.hasBuff("Weakened") || player.statStore.hasBuff("Drained") || CombatAbilities.Cure.curableDebuffs())
            {
               this.nadiaCombatActions2();
            }
            else if(player.HP < player.maxOverHP())
            {
               this.nadiaCombatActions1();
            }
            else
            {
               this.nadiaCombatActions4();
            }
         }
         else
         {
            outputText("Nadia takes her staff out, ready to assist you.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerNadia,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Nadia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Nadia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Nadia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
      }
      
      public function nadiaCombatActions0() : void
      {
         outputText("Nadia looks for an opening in the battle.\n\n");
      }
      
      public function nadiaCombatActions1() : void
      {
         outputText("Nadia incants a spell as a green pulse emanates from her staff. The glow rapidly whirls around you until dissipating into you, closing injuries almost instantly.");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerNadia);
         _loc1_ += player.statusEffectv2(StatusEffects.CombatFollowerNadia);
         _loc1_ += scalingBonusIntelligenceCompanion();
         _loc1_ += scalingBonusWisdomCompanion();
         _loc1_ *= player.statusEffectv3(StatusEffects.CombatFollowerNadia);
         _loc1_ *= 7;
         var _loc2_:Boolean = false;
         var _loc3_:int = 25;
         if(rand(100) < _loc3_)
         {
            _loc2_ = true;
            _loc1_ *= 1.75;
         }
         _loc1_ = Math.round(_loc1_);
         if(player.hasStatusEffect(StatusEffects.CombatWounds))
         {
            if(player.statusEffectv1(StatusEffects.CombatWounds) > 0.04)
            {
               player.addStatusValue(StatusEffects.CombatWounds,1,-0.04);
            }
            else
            {
               player.removeStatusEffect(StatusEffects.CombatWounds);
            }
         }
         outputText("<b>([font-heal]+" + _loc1_ + "[/font])</b>.");
         if(_loc2_)
         {
            outputText(" <b>*Critical Heal!*</b>");
         }
         pc.HPChange(_loc1_,false,false);
         outputText("\n\n");
      }
      
      public function nadiaCombatActions2() : void
      {
         outputText("Nadia channels white magic to purge all negative effects upon you. You can see the essence escape you in a puff of glittery smoke.\n\n");
         CombatAbilities.Cure.doEffect(false);
      }
      
      public function nadiaCombatActions3() : void
      {
         outputText("Nadia calls on the power of mercy in order to deny defeat. A small aura of magic shields your heart as spell takes effect, ready to safeguard your victory.\n\n");
         player.createStatusEffect(StatusEffects.TearsOfDenial,1,0,0,0);
      }
      
      public function nadiaCombatActions4() : void
      {
         outputText("Placing her palms together, Nadia\'s aura flares. Soulforce leaks out around her as she brings her palms out to her sides. Eyes focused on you, Nadia forms six ethereal swords, each nearly six feet long, splaying out behind her like a fan of blades. ");
         outputText("She thrusts her hand outwards and the ethereal blades shoot towards opponent" + (monster.plural ? "s" : "") + " faster than your eyes can follow them. ");
         var _loc1_:Number = 6;
         while(_loc1_-- > 0)
         {
            this.BladesD1();
         }
         outputText("damage!\n\n");
      }
      
      private function BladesD1() : void
      {
         var _loc1_:Number = player.statusEffectv2(StatusEffects.CombatFollowerNadia) * 0.5;
         _loc1_ += scalingBonusWisdomCompanion() * 0.5;
         if(_loc1_ < 10)
         {
            _loc1_ = 10;
         }
         _loc1_ *= player.statusEffectv4(StatusEffects.CombatFollowerNadia);
         var _loc2_:Boolean = false;
         var _loc3_:int = 5;
         if(player.statusEffectv2(StatusEffects.CombatFollowerNadia) <= 200)
         {
            _loc3_ += player.statusEffectv2(StatusEffects.CombatFollowerNadia) / 10;
         }
         if(player.statusEffectv2(StatusEffects.CombatFollowerNadia) > 200)
         {
            _loc3_ += 20;
         }
         if(rand(100) < _loc3_)
         {
            _loc2_ = true;
            _loc1_ *= 1.75;
         }
         var _loc4_:Number = 0.9;
         _loc4_ += rand(21) * 0.01;
         _loc1_ *= _loc4_;
         _loc1_ = Math.round(_loc1_);
         doMinionMagDamage(_loc1_,true,true);
         if(_loc2_ == true)
         {
            outputText(" <b>*Critical Hit!*</b>");
         }
         outputText(" ");
      }
      
      public function etnaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerEtna) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.etnaCombatActions0();
               }
               else
               {
                  if(_loc1_ < 7)
                  {
                     this.etnaCombatActions1();
                  }
                  if(_loc1_ >= 7 && _loc1_ < 15)
                  {
                     this.etnaCombatActions2();
                  }
                  if(_loc1_ >= 15)
                  {
                     if(monster.monsterIsStunned())
                     {
                        if(rand(2) == 0)
                        {
                           this.etnaCombatActions1();
                        }
                        else
                        {
                           this.etnaCombatActions2();
                        }
                     }
                     else
                     {
                        this.etnaCombatActions3();
                     }
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.etnaCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 10)
               {
                  this.etnaCombatActions1();
               }
               if(_loc1_ >= 10 && _loc1_ < 16)
               {
                  this.etnaCombatActions2();
               }
               if(_loc1_ >= 16)
               {
                  if(monster.monsterIsStunned())
                  {
                     if(rand(2) == 0)
                     {
                        this.etnaCombatActions1();
                     }
                     else
                     {
                        this.etnaCombatActions2();
                     }
                  }
                  else
                  {
                     this.etnaCombatActions3();
                  }
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.etnaCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  this.etnaCombatActions1();
               }
               if(_loc1_ >= 14 && _loc1_ < 18)
               {
                  this.etnaCombatActions2();
               }
               if(_loc1_ >= 18)
               {
                  if(monster.monsterIsStunned())
                  {
                     if(rand(2) == 0)
                     {
                        this.etnaCombatActions1();
                     }
                     else
                     {
                        this.etnaCombatActions2();
                     }
                  }
                  else
                  {
                     this.etnaCombatActions3();
                  }
               }
            }
         }
         else
         {
            outputText("Etna takes flight, her tail taking aim at [themonster], ready for aerial bombardment.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerEtna,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Etna" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Etna" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Etna" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function etnaCombatActions0() : void
      {
         outputText("Etna flies around, looking for an opportunity to strike.\n\n");
      }
      
      public function etnaCombatActions1() : void
      {
         var _loc1_:Number = Math.round(player.statusEffectv2(StatusEffects.CombatFollowerEtna) * this.increasedEfficiencyOfAttacks());
         outputText("Etna shoots a spike at [themonster], you can see the telltale sign of arousal in [monster his] movement. ");
         monster.teased(Math.round(monster.lustVuln * _loc1_));
         outputText("\n\n");
      }
      
      public function etnaCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerEtna);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Etna dives at [themonster], mauling [monster his] viciously with her claws before taking flight again. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function etnaCombatActions3() : void
      {
         outputText("Etna dives at [themonster] and crashes boob first into [monster his] face, staggering it before taking flight again.\n\n");
         monster.createStatusEffect(StatusEffects.Stunned,2,0,0,0);
      }
      
      public function auroraCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerAurora) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.auroraCombatActions0();
               }
               else
               {
                  if(_loc1_ < 5)
                  {
                     this.auroraCombatActions1();
                  }
                  if(_loc1_ >= 5 && _loc1_ < 10)
                  {
                     this.auroraCombatActions2();
                  }
                  if(_loc1_ >= 10 && _loc1_ < 15)
                  {
                     this.auroraCombatActions3();
                  }
                  if(_loc1_ >= 15)
                  {
                     this.auroraCombatActions4();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.auroraCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 11)
               {
                  this.auroraCombatActions1();
               }
               if(_loc1_ >= 11 && _loc1_ < 15)
               {
                  this.auroraCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 18)
               {
                  this.auroraCombatActions3();
               }
               if(_loc1_ >= 18)
               {
                  this.auroraCombatActions4();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.auroraCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 13)
               {
                  this.auroraCombatActions1();
               }
               if(_loc1_ >= 13 && _loc1_ < 16)
               {
                  this.auroraCombatActions2();
               }
               if(_loc1_ == 16 || _loc1_ == 17)
               {
                  this.auroraCombatActions3();
               }
               if(_loc1_ >= 18)
               {
                  this.auroraCombatActions4();
               }
            }
         }
         else
         {
            outputText("Aurora assume combat stance.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerAurora,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Aurora" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Aurora" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Aurora" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function auroraCombatActions0() : void
      {
         outputText("Aurora look for an opening in the battle.\n\n");
      }
      
      public function auroraCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAurora);
         var _loc2_:Number = player.statusEffectv3(StatusEffects.CombatFollowerAurora);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Aurora thrust her hand at [themonster]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function auroraCombatActions2() : void
      {
         outputText("Aurora move in front of you deflecting the opponent attacks with her body in order to assist your own defence.\n\n");
         player.createStatusEffect(StatusEffects.CompBoostingPCArmorValue,0,0,0,0);
      }
      
      public function auroraCombatActions3() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAurora);
         var _loc2_:Number = player.statusEffectv3(StatusEffects.CombatFollowerAurora);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ *= 3;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Aurora thrust her hand at [themonster]. Her claws hits thrice against [themonster], dealing ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText(" damage!\n\n");
         if(!monster.isImmuneToBleed())
         {
            if(monster.hasStatusEffect(StatusEffects.Hemorrhage2))
            {
               monster.addStatusValue(StatusEffects.Hemorrhage2,1,1);
            }
            else
            {
               monster.createStatusEffect(StatusEffects.Hemorrhage2,3,0.1,0,0);
            }
         }
      }
      
      public function auroraCombatActions4() : void
      {
         var _loc1_:Number = scalingBonusStrengthCompanion() + scalingBonusToughnessCompanion();
         if(monster.monsterIsStunned())
         {
            _loc1_ *= 5;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Aurora flaps her huge bat wings at [themonster] trying to knock it down.\n\n");
         doMinionPhysDamage(_loc1_,true,true);
         if(!monster.monsterIsStunned())
         {
            monster.createStatusEffect(StatusEffects.Stunned,2,0,0,0);
         }
      }
      
      public function ghoulishVampServCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerGVampServ) > 0)
         {
            _loc1_ = rand(3);
            if(_loc1_ == 0)
            {
               this.ghoulishVampServCombatActions1();
            }
            if(_loc1_ == 1)
            {
               this.ghoulishVampServCombatActions2();
            }
            if(_loc1_ == 2)
            {
               this.ghoulishVampServCombatActions3();
            }
         }
         else
         {
            outputText(flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + " assume combat stance.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerGVampServ,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "" + flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + "" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "" + flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + "" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "" + flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + "" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function ghoulishVampServCombatActions1() : void
      {
         var _loc3_:VampireThirstEffect = null;
         var _loc4_:Number = NaN;
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerGVampServ);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerGVampServ);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ *= 1 + _loc2_ * 0.15;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText(flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + " leaps into the fray, delivering a deadly slash with " + (SceneLib.ghoulishVampireServant.ghoulGender() ? "her" : "his") + " clawed hand. [Themonster] begins to bleed ");
         doMinionPhysDamage(_loc1_,true,true);
         if(monster.canMonsterBleed())
         {
            outputText(" profusely");
            if(monster.hasStatusEffect(StatusEffects.Hemorrhage))
            {
               monster.removeStatusEffect(StatusEffects.Hemorrhage);
            }
            monster.createStatusEffect(StatusEffects.Hemorrhage,5,0.01,0,0);
         }
         outputText(".");
         if(player.racialScore(Races.VAMPIRE) >= 20 || player.racialScore(Races.DRACULA) >= 22)
         {
            outputText(" The blood being redirected and absorbed by you!");
            pc.HPChange(_loc1_,true,false);
            _loc3_ = player.statusEffectByType(StatusEffects.VampireThirst) as VampireThirstEffect;
            _loc4_ = 1;
            if(player.perkv1(IMutationsLib.HollowFangsIM) >= 3)
            {
               _loc4_ += 1;
            }
            if(player.perkv1(IMutationsLib.HollowFangsIM) >= 4)
            {
               _loc4_ += 3;
            }
            if(player.perkv1(IMutationsLib.VampiricBloodstreamIM) >= 4)
            {
               _loc4_ *= 2;
            }
            if(player.hasPerk(PerkLib.BloodMastery))
            {
               _loc4_ *= 2;
            }
            _loc3_.drink(_loc4_);
         }
         outputText("\n\n");
      }
      
      public function ghoulishVampServCombatActions2() : void
      {
         var _loc1_:Number = NaN;
         outputText(flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + " leaps onto your opponent, attempting to hold it in place as " + flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + " tries to get in a vicious bite! ");
         if(rand(3) > 0)
         {
            _loc1_ = scalingBonusStrengthCompanion() * 2;
            if(monster.monsterIsStunned())
            {
               _loc1_ *= 2;
            }
            _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
            outputText("[Themonster] is pinned under your ghoulish partner\'s body!");
            doMinionPhysDamage(_loc1_,true,true);
            if(!monster.monsterIsStunned())
            {
               monster.createStatusEffect(StatusEffects.Stunned,2,0,0,0);
            }
         }
         else
         {
            outputText("[Themonster] manages to shove your servant back!");
         }
         outputText("\n\n");
      }
      
      public function ghoulishVampServCombatActions3() : void
      {
         var _loc1_:Number = scalingBonusStrengthCompanion() * 2;
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerGVampServ);
         _loc1_ *= 1 + _loc2_ * 0.1;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText(flags[kFLAGS.GHOULISH_VAMPIRE_SERVANT_NAME] + " charges from a wide angle, surprising your opponent and biting straight into " + (monster.hasCock() ? "his" : "her") + " flesh to extract some of its soul force. The ghoul is pushed back, but still manages to steal a bite and some soul force from " + (SceneLib.ghoulishVampireServant.ghoulGender() ? "her" : "his") + " victim! ");
         doMinionPhysDamage(_loc1_,true,true);
         pc.HPChange(_loc1_,true,false);
         pc.SoulforceChange(Math.round(_loc1_ * 0.2));
         var _loc3_:VampireThirstEffect = player.statusEffectByType(StatusEffects.VampireThirst) as VampireThirstEffect;
         var _loc4_:Number = 1;
         if(player.perkv1(IMutationsLib.HollowFangsIM) >= 3)
         {
            _loc4_ += 1;
         }
         if(player.perkv1(IMutationsLib.HollowFangsIM) >= 4)
         {
            _loc4_ += 3;
         }
         if(player.perkv1(IMutationsLib.VampiricBloodstreamIM) >= 4)
         {
            _loc4_ *= 2;
         }
         if(player.hasPerk(PerkLib.BloodMastery))
         {
            _loc4_ *= 2;
         }
         _loc3_.drink(_loc4_);
         outputText("\n\n");
      }
      
      public function ayaneCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.ayaneCombatActions0();
               }
               else
               {
                  if(_loc1_ < 7)
                  {
                     if(player.HP < player.maxOverHP())
                     {
                        this.ayaneCombatActions1();
                     }
                     else if(rand(2) == 0)
                     {
                        if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                        {
                           this.ayaneCombatActions3();
                        }
                        else
                        {
                           this.ayaneCombatActions2();
                        }
                     }
                     else
                     {
                        this.ayaneCombatActions3();
                     }
                  }
                  if(_loc1_ >= 7 && _loc1_ < 15)
                  {
                     if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                     {
                        this.ayaneCombatActions3();
                     }
                     else
                     {
                        this.ayaneCombatActions2();
                     }
                  }
                  if(_loc1_ >= 15)
                  {
                     this.ayaneCombatActions3();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.ayaneCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 10)
               {
                  if(player.HP < player.maxOverHP())
                  {
                     this.ayaneCombatActions1();
                  }
                  else if(rand(2) == 0)
                  {
                     if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                     {
                        this.ayaneCombatActions3();
                     }
                     else
                     {
                        this.ayaneCombatActions2();
                     }
                  }
                  else
                  {
                     this.ayaneCombatActions3();
                  }
               }
               if(_loc1_ >= 10 && _loc1_ < 16)
               {
                  if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                  {
                     this.ayaneCombatActions3();
                  }
                  else
                  {
                     this.ayaneCombatActions2();
                  }
               }
               if(_loc1_ >= 16)
               {
                  this.ayaneCombatActions3();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.ayaneCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  if(player.HP < player.maxOverHP())
                  {
                     this.ayaneCombatActions1();
                  }
                  else if(rand(2) == 0)
                  {
                     if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                     {
                        this.ayaneCombatActions3();
                     }
                     else
                     {
                        this.ayaneCombatActions2();
                     }
                  }
                  else
                  {
                     this.ayaneCombatActions3();
                  }
               }
               if(_loc1_ >= 14 && _loc1_ < 18)
               {
                  if(player.statusEffectv4(StatusEffects.CombatFollowerAyane) > 1)
                  {
                     this.ayaneCombatActions3();
                  }
                  else
                  {
                     this.ayaneCombatActions2();
                  }
               }
               if(_loc1_ >= 18)
               {
                  this.ayaneCombatActions3();
               }
            }
         }
         else
         {
            outputText("Ayane takes her staff and arcane focus out, ready to assist you.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerAyane,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Ayane" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Ayane" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Ayane" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function ayaneCombatActions0() : void
      {
         outputText("Ayane looks for an opening in the battle.\n\n");
      }
      
      public function ayaneCombatActions1() : void
      {
         outputText("Ayane incants a spell and you sigh in relief as your wounds heal slightly.");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAyane);
         _loc1_ += scalingBonusIntelligenceCompanion();
         _loc1_ *= player.statusEffectv3(StatusEffects.CombatFollowerAyane);
         _loc1_ *= 5;
         var _loc2_:Boolean = false;
         var _loc3_:int = 25;
         if(rand(100) < _loc3_)
         {
            _loc2_ = true;
            _loc1_ *= 1.75;
         }
         _loc1_ = Math.round(_loc1_);
         if(player.hasStatusEffect(StatusEffects.CombatWounds))
         {
            if(player.statusEffectv1(StatusEffects.CombatWounds) > 0.03)
            {
               player.addStatusValue(StatusEffects.CombatWounds,1,-0.03);
            }
            else
            {
               player.removeStatusEffect(StatusEffects.CombatWounds);
            }
         }
         outputText("<b>([font-heal]+" + _loc1_ + "[/font])</b>.");
         if(_loc2_)
         {
            outputText(" <b>*Critical Heal!*</b>");
         }
         pc.HPChange(_loc1_,false,false);
         outputText("\n\n");
      }
      
      public function ayaneCombatActions2() : void
      {
         outputText("Ayane surges in front of you, her staff at the ready.\n\n");
         player.addStatusValue(StatusEffects.CombatFollowerAyane,4,1);
      }
      
      public function ayaneCombatActions3() : void
      {
         outputText("Ayane spins her staff in a circle as her tails starts to move, wildly dousing [themonster] in foxfire. ");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAyane) + player.statusEffectv2(StatusEffects.CombatFollowerAyane);
         _loc1_ += scalingBonusIntelligenceCompanion() * 0.6 + scalingBonusWisdomCompanion() * 0.4;
         var _loc2_:Boolean = false;
         var _loc3_:int = 25;
         if(monster.isImmuneToCrits() && !player.hasPerk(PerkLib.EnableCriticals))
         {
            _loc3_ = 0;
         }
         if(rand(100) < _loc3_)
         {
            _loc2_ = true;
            _loc1_ *= 1.75;
         }
         _loc1_ *= 2.5;
         _loc1_ *= 1 + (player.statusEffectv3(StatusEffects.CombatFollowerAyane) * 2 - 2);
         if(monster.short == "goo-girl")
         {
            _loc1_ = Math.round(_loc1_ * 1.5);
         }
         _loc1_ *= 4;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(monster.lustVuln == 0)
         {
            outputText("  It has no effect!  Ayane foe clearly does not experience lust in the same way as her.");
         }
         var _loc4_:Number = monster.lustVuln * ((player.statusEffectv1(StatusEffects.CombatFollowerAyane) / 3 + player.statusEffectv2(StatusEffects.CombatFollowerAyane) / 2) * (player.statusEffectv3(StatusEffects.CombatFollowerAyane) * 5 + rand(monster.lib + monster.cor + 100)));
         if(monster.lust < monster.maxLust() * 0.3)
         {
            outputText("[Themonster] squirms as the magic affects [monster him].  ");
         }
         if(monster.lust >= monster.maxLust() * 0.3 && monster.lust < monster.maxLust() * 0.6)
         {
            if(monster.plural)
            {
               outputText("[Themonster] stagger, suddenly weak and having trouble focusing on staying upright.  ");
            }
            else
            {
               outputText("[Themonster] staggers, suddenly weak and having trouble focusing on staying upright.  ");
            }
         }
         if(monster.lust >= monster.maxLust() * 0.6)
         {
            outputText("[Themonster]\'");
            if(!monster.plural)
            {
               outputText("s");
            }
            outputText(" eyes glaze over with desire for a moment.  ");
         }
         _loc4_ *= 0.125;
         _loc4_ = Math.round(monster.lustVuln * _loc4_);
         monster.teased(_loc4_);
         outputText(" ");
         doMinionFireDamage(_loc1_,true,true);
         if(_loc2_)
         {
            outputText(" <b>*Critical Hit!*</b>");
         }
         outputText("\n\n");
      }
      
      public function divaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerDiva) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerDiva,4,1);
         }
      }
      
      public function divaCombatActions0() : void
      {
      }
      
      public function alvinaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerAlvina) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.alvinaCombatActions0();
               }
               else
               {
                  if(_loc1_ < 9)
                  {
                     this.alvinaCombatActions1();
                  }
                  if(_loc1_ >= 9 && _loc1_ < 12)
                  {
                     this.alvinaCombatActions2();
                  }
                  if(_loc1_ >= 12 && _loc1_ < 16)
                  {
                     this.alvinaCombatActions3();
                  }
                  if(_loc1_ >= 16 && _loc1_ < 19)
                  {
                     this.alvinaCombatActions4();
                  }
                  if(_loc1_ == 19)
                  {
                     this.alvinaCombatActions5();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.alvinaCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 11)
               {
                  this.alvinaCombatActions1();
               }
               if(_loc1_ >= 11 && _loc1_ < 14)
               {
                  this.alvinaCombatActions2();
               }
               if(_loc1_ >= 14 && _loc1_ < 17)
               {
                  this.alvinaCombatActions3();
               }
               if(_loc1_ >= 17 && _loc1_ < 19)
               {
                  this.alvinaCombatActions4();
               }
               if(_loc1_ == 19)
               {
                  this.alvinaCombatActions5();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.alvinaCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 13)
               {
                  this.alvinaCombatActions1();
               }
               if(_loc1_ >= 13 && _loc1_ < 15)
               {
                  this.alvinaCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 17)
               {
                  this.alvinaCombatActions3();
               }
               if(_loc1_ >= 17 && _loc1_ < 19)
               {
                  this.alvinaCombatActions4();
               }
               if(_loc1_ == 19)
               {
                  this.alvinaCombatActions5();
               }
            }
         }
         else
         {
            outputText("Alvina nonchalantly grabs her scythe, smirking sadistically as she opens her spellbook.\n\n");
            outputText("\"<i>I’m amused you would have me fight with you against such a lowly opponent [name]. This is a task unworthy of my time but regardless I will take great pleasure in destroying ");
            if(monster.plural)
            {
               outputText("these");
            }
            else
            {
               outputText("this");
            }
            outputText(" vermin. It\'s not worth me trying too hard however, just enough that I can record the results into my field experimentation book.</i>\"\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerAlvina,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Alvina" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Alvina" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Alvina" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function alvinaCombatActions0() : void
      {
         outputText("Alvina is studying her spellbook, readying her next action.\n\n");
      }
      
      public function alvinaCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv2(StatusEffects.CombatFollowerAlvina);
         _loc1_ += scalingBonusIntelligenceCompanion() * 4;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Alvina incants a spell and freezes the enemy solid, now\'s your chance! ");
         doMinionIceDamage(_loc1_,true,true);
         if(!monster.hasPerk(PerkLib.Resolute))
         {
            monster.createStatusEffect(StatusEffects.Stunned,2,0,0,0);
         }
         else
         {
            outputText("\nHowever, [Themonster] was able to break out of its prison!");
         }
         outputText("\n\n");
      }
      
      public function alvinaCombatActions2() : void
      {
         var _loc1_:Number = Math.round(player.statusEffectv2(StatusEffects.CombatFollowerAlvina) / 3);
         _loc1_ + rand(player.statusEffectv3(StatusEffects.CombatFollowerAlvina) - player.statusEffectv2(StatusEffects.CombatFollowerAlvina) * 2 + monster.cor + 100) / 3;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Alvina incants a spell and a powerful wave of lust hits [themonster], leaving it more than aroused! ");
         monster.teased(Math.round(monster.lustVuln * _loc1_));
         outputText("\n\n");
      }
      
      public function alvinaCombatActions3() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAlvina);
         var _loc2_:Number = 25;
         _loc1_ += scalingBonusStrengthCompanion() * 0.5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.03;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 2.5 + (_loc2_ - 50) * 0.025;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 3.75 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 4.75 + (_loc2_ - 150) * 0.015;
         }
         else
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.01;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Alvina slices at [themonster] with her scythe, leaving deep wounds. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
         if(!monster.isImmuneToBleed())
         {
            if(monster.hasStatusEffect(StatusEffects.Hemorrhage2))
            {
               monster.addStatusValue(StatusEffects.Hemorrhage2,1,1);
            }
            else
            {
               monster.createStatusEffect(StatusEffects.Hemorrhage2,3,0.1,0,0);
            }
         }
      }
      
      public function alvinaCombatActions4() : void
      {
         var _loc1_:Number = player.statusEffectv2(StatusEffects.CombatFollowerAlvina);
         _loc1_ += scalingBonusIntelligenceCompanion() * 4;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(monster.plural)
         {
            _loc1_ *= 5;
         }
         outputText("Alvina sighs in annoyance and tosses a fireball which explodes on impact, setting " + (monster.plural ? "all " : "") + "the enem" + (monster.plural ? "ies " : "y") + " on fire!\n\n");
         doMinionFireDamage(_loc1_);
         if(!monster.hasPerk(PerkLib.Resolute))
         {
            monster.createStatusEffect(StatusEffects.Stunned,2,0,0,0);
         }
         else
         {
            outputText("However, [Themonster] quickly regains their bearings!\n\n");
         }
      }
      
      public function alvinaCombatActions5() : void
      {
         var _loc1_:Number = player.statusEffectv2(StatusEffects.CombatFollowerAlvina);
         _loc1_ += scalingBonusIntelligenceCompanion() * 40;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Alvina is looking terribly bored.\n\n");
         outputText("\"<i>[name] I am seriously going to fall asleep at this rate so if you would let me handle this...</i>\"\n\n");
         outputText("Without any warning she opens both hands, her scythe floating by her side as she gets to work, tracing a pattern in the air as the very reality in front of you collapses! You watch in horror and awe as a swirling hole of empty blackness pulls your opponent into what looks to be a null space between dimensions. ");
         outputText(monster.capitalA + monster.short + " reappears a few seconds later with gashes and wounds all over as the black hole, for what else could it be, collapses on itself and explodes in a deflagration of black magic so strong you are pushed back a few meters. ");
         doMinionMagDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function mitziCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerMitzi) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.mitziCombatActions0();
               }
               else
               {
                  if(_loc1_ < 9)
                  {
                     this.mitziCombatActions1();
                  }
                  if(_loc1_ >= 9 && _loc1_ < 14)
                  {
                     this.mitziCombatActions2();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.mitziCombatActions3();
                  }
                  if(_loc1_ >= 17)
                  {
                     this.mitziCombatActions4();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.mitziCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 12)
               {
                  this.mitziCombatActions1();
               }
               if(_loc1_ >= 12 && _loc1_ < 15)
               {
                  this.mitziCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 18)
               {
                  this.mitziCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.mitziCombatActions4();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.mitziCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  this.mitziCombatActions1();
               }
               if(_loc1_ == 14 || _loc1_ == 15)
               {
                  this.mitziCombatActions2();
               }
               if(_loc1_ == 16 || _loc1_ == 17)
               {
                  this.mitziCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.mitziCombatActions4();
               }
            }
         }
         else
         {
            outputText("Mitzi grabs a couple needles off her belt along with her daughters and adopts a fighting stance.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerMitzi,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Mitzi" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Mitzi" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Mitzi" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function mitziCombatActions0() : void
      {
         outputText("Mitzi and her daughters stand by, waiting for an opportunity to attack.\n\n");
      }
      
      public function mitziCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerMitzi);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Mitzi takes a couple needles from her belt then hurls them at [themonster]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function mitziCombatActions2() : void
      {
         outputText("Lildea pulls out a bubbling vial of a green liquid then tosses at [themonster]. The vial shatters on contact, causing the contents to spill onto [monster him]. ");
         doMinionPoisonDamage((player.statusEffectv2(StatusEffects.CombatFollowerMitzi) + 100) * this.increasedEfficiencyOfAttacks(),true,true);
         outputText("\n\n");
         if(monster.hasStatusEffect(StatusEffects.PoisonDoTH))
         {
            monster.addStatusValue(StatusEffects.PoisonDoTH,1,1);
         }
         else
         {
            monster.createStatusEffect(StatusEffects.PoisonDoTH,4,0.02,0,0);
         }
      }
      
      public function mitziCombatActions3() : void
      {
         var _loc1_:Number = Math.round(player.statusEffectv3(StatusEffects.CombatFollowerMitzi) * this.increasedEfficiencyOfAttacks());
         outputText("Furxia throws out a barrage of aphrodisia laced needles at [themonster]. ");
         monster.teased(Math.round(monster.lustVuln * _loc1_));
         outputText("\n\n");
      }
      
      public function mitziCombatActions4() : void
      {
         outputText("Roxy whips out two circular glass bottles filled with a pink liquid. She tosses them at [themonster] releasing a cloud of pink fog around [monster him]. ");
         monster.teased(Math.round(monster.lustVuln * (rand(player.statusEffectv3(StatusEffects.CombatFollowerMitzi)) + 100) * this.increasedEfficiencyOfAttacks()));
         outputText("\n\n");
         if(monster.hasStatusEffect(StatusEffects.LustDoTH))
         {
            monster.addStatusValue(StatusEffects.LustDoTH,1,1);
         }
         else
         {
            monster.createStatusEffect(StatusEffects.LustDoTH,4,0.02,0,0);
         }
      }
      
      public function excelliaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerExcellia) > 0)
         {
            if(player.HP < player.maxHP() * 0.5)
            {
               this.excelliaCombatActions5();
            }
            else
            {
               _loc1_ = rand(20);
               if(this.downTo01Idle())
               {
                  if(rand(100) == 0)
                  {
                     this.excelliaCombatActions0();
                  }
                  else
                  {
                     if(_loc1_ < 9)
                     {
                        this.excelliaCombatActions1();
                     }
                     if(_loc1_ >= 9 && _loc1_ < 14)
                     {
                        this.excelliaCombatActions2();
                     }
                     if(_loc1_ >= 14 && _loc1_ < 17)
                     {
                        this.excelliaCombatActions3();
                     }
                     if(_loc1_ >= 17)
                     {
                        this.excelliaCombatActions4();
                     }
                  }
               }
               else if(this.downTo20Idle())
               {
                  if(_loc1_ < 4)
                  {
                     this.excelliaCombatActions0();
                  }
                  if(_loc1_ >= 4 && _loc1_ < 12)
                  {
                     this.excelliaCombatActions1();
                  }
                  if(_loc1_ >= 12 && _loc1_ < 15)
                  {
                     this.excelliaCombatActions2();
                  }
                  if(_loc1_ >= 15 && _loc1_ < 18)
                  {
                     this.excelliaCombatActions3();
                  }
                  if(_loc1_ == 18 || _loc1_ == 19)
                  {
                     this.excelliaCombatActions4();
                  }
               }
               else
               {
                  if(_loc1_ < 10)
                  {
                     this.excelliaCombatActions0();
                  }
                  if(_loc1_ >= 10 && _loc1_ < 14)
                  {
                     this.excelliaCombatActions1();
                  }
                  if(_loc1_ == 14 || _loc1_ == 15)
                  {
                     this.excelliaCombatActions2();
                  }
                  if(_loc1_ == 16 || _loc1_ == 17)
                  {
                     this.excelliaCombatActions3();
                  }
                  if(_loc1_ == 18 || _loc1_ == 19)
                  {
                     this.excelliaCombatActions4();
                  }
               }
            }
         }
         else
         {
            outputText("Excellia drops into a fighting stance, ready to take on [themonster].\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerExcellia,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Excellia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Excellia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Excellia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function excelliaCombatActions0() : void
      {
         outputText("Excellia glares at [themonster], looking for an opportunity to strike\n\n");
      }
      
      public function excelliaCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerExcellia);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Excellia moos out as she charges at [themonster] at full force, delivering a devastating blow. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function excelliaCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerExcellia);
         _loc1_ += scalingBonusStrengthCompanion() * 3.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Excellia lunges at [themonster], throwing her full weight at [monster him] for ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText(" damage.\n\n");
      }
      
      public function excelliaCombatActions3() : void
      {
         var _loc1_:Number = Math.round(player.statusEffectv2(StatusEffects.CombatFollowerExcellia) * 5 * this.increasedEfficiencyOfAttacks());
         outputText("Excellia smirks as she stares down [themonster]. She lunges at [monster him] with a hip check, effectively knocking back and dazing [monster him]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
         monster.createStatusEffect(StatusEffects.Stunned,0,0,0,0);
         if(!monster.hasStatusEffect(StatusEffects.LoweredAccuracy))
         {
            monster.createStatusEffect(StatusEffects.LoweredAccuracy,40,0,0,0);
         }
      }
      
      public function excelliaCombatActions4() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerExcellia);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerExcellia);
         _loc2_ *= 1.6 + 0.15 * rand(7);
         _loc1_ += scalingBonusStrengthCompanion();
         _loc1_ += _loc2_ * 2;
         _loc1_ = Math.round(_loc1_ * 5 * this.increasedEfficiencyOfAttacks());
         outputText("Excellia lets out a battle cry as she charges at [themonster]. She thrashes, headbutts, and kicks [monster him] with one powerful blow after another. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function excelliaCombatActions5() : void
      {
         outputText("Excellia gasps when notices that you\'re hurt.\n\n");
         outputText("\"<i>[name]! Hang on!</i>\"\n\n");
         outputText("She quickly grabs you and shoves you down onto one of her leaking nipples. The restorative milk squirts into your mouth, giving you a burst of energy and healing some of your wounds.\n\n");
         pc.HPChange(Math.round(player.maxHP() * 0.25),true,false);
         dynStats("lus",5,"scale",false);
         fatigue(-50);
      }
      
      public function amilyCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerAmily) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.amilyCombatActions0();
               }
               else
               {
                  if(_loc1_ < 9)
                  {
                     this.amilyCombatActions1();
                  }
                  if(_loc1_ >= 9 && _loc1_ < 14)
                  {
                     this.amilyCombatActions2();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.amilyCombatActions3();
                  }
                  if(_loc1_ >= 17)
                  {
                     this.amilyCombatActions4();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.amilyCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 12)
               {
                  this.amilyCombatActions1();
               }
               if(_loc1_ >= 12 && _loc1_ < 15)
               {
                  this.amilyCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 18)
               {
                  this.amilyCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.amilyCombatActions4();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.amilyCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  this.amilyCombatActions1();
               }
               if(_loc1_ == 14 || _loc1_ == 15)
               {
                  this.amilyCombatActions2();
               }
               if(_loc1_ == 16 || _loc1_ == 17)
               {
                  this.amilyCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.amilyCombatActions4();
               }
            }
         }
         else
         {
            outputText("Amily takes cover, ready to bombard [themonster] with blow darts and blades while hidden from view.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerAmily,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Amily" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Amily" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Amily" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function amilyCombatActions0() : void
      {
         outputText("Amily remains hidden, making sure she has escaped from sight.\n\n");
      }
      
      public function amilyCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAmily);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Amily peeks out from her cover before shooting a blowdart at [themonster]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function amilyCombatActions2() : void
      {
         outputText("Amily peeks out from her cover, taking careful aim as she shoots a blow dart at [themonster]’s eyes. ");
         monster.createStatusEffect(StatusEffects.Blind,2,0,0,0);
         if(rand(3) == 0 || monster.hasPerk(PerkLib.Resolute))
         {
            outputText("[Themonster] shakes off the blow, but they’re still blinded from the impact.\n\n");
         }
         else
         {
            outputText("[Themonster] recoils as they’re momentarily disoriented.");
            monster.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
         }
      }
      
      public function amilyCombatActions3() : void
      {
         outputText("Amily peeks out from her cover, shooting a poisoned dart, debilitating the enemy.\n\n");
         if(monster.hasStatusEffect(StatusEffects.EnemyLoweredDamageH))
         {
            monster.addStatusValue(StatusEffects.EnemyLoweredDamageH,1,1);
         }
         else
         {
            monster.createStatusEffect(StatusEffects.EnemyLoweredDamageH,3,50,0,0);
         }
      }
      
      public function amilyCombatActions4() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerAmily);
         _loc1_ += scalingBonusStrengthCompanion() * 10;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Amily rushes out with her dagger. Blitzing through, she slices through them with a flurry of swift cuts before leaping off of them, away from view. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText(" ");
         doMinionPoisonDamage(player.statusEffectv2(StatusEffects.CombatFollowerAmily) + 100,true,true);
         outputText("\n\n");
         if(!monster.isImmuneToBleed())
         {
            if(monster.hasStatusEffect(StatusEffects.Hemorrhage2))
            {
               monster.addStatusValue(StatusEffects.Hemorrhage2,1,1);
            }
            else
            {
               monster.createStatusEffect(StatusEffects.Hemorrhage2,3,0.1,0,0);
            }
         }
         if(monster.hasStatusEffect(StatusEffects.PoisonDoTH))
         {
            monster.addStatusValue(StatusEffects.PoisonDoTH,1,1);
         }
         else
         {
            monster.createStatusEffect(StatusEffects.PoisonDoTH,4,0.02,0,0);
         }
      }
      
      public function siegweirdCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerSiegweird) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerSiegweird,4,1);
         }
      }
      
      public function siegweirdCombatActions0() : void
      {
      }
      
      public function zenjiCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerZenji) > 0)
         {
            if(player.HP < player.maxHP() * 0.35 && player.statusEffectv3(StatusEffects.CombatFollowerZenji) < 4 && rand(10) > 1)
            {
               this.zenjiCombatActions5();
            }
            else
            {
               _loc1_ = rand(20);
               if(this.downTo01Idle())
               {
                  if(rand(100) == 0)
                  {
                     this.zenjiCombatActions0();
                  }
                  else
                  {
                     if(_loc1_ < 8)
                     {
                        this.zenjiCombatActions1();
                     }
                     if(_loc1_ >= 8 && _loc1_ < 14)
                     {
                        this.zenjiCombatActions2();
                     }
                     if(_loc1_ >= 14 && _loc1_ < 18)
                     {
                        if(player.lust > player.maxLust() * 0.7)
                        {
                           this.zenjiCombatActions3();
                        }
                        else
                        {
                           _loc1_ = rand(20);
                           if(_loc1_ < 10)
                           {
                              this.zenjiCombatActions0();
                           }
                           if(_loc1_ >= 10 && _loc1_ < 14)
                           {
                              this.zenjiCombatActions1();
                           }
                           if(_loc1_ >= 14 && _loc1_ < 18)
                           {
                              this.zenjiCombatActions2();
                           }
                           if(_loc1_ == 18 || _loc1_ == 19)
                           {
                              this.zenjiCombatActions4();
                           }
                        }
                     }
                     if(_loc1_ >= 18)
                     {
                        this.zenjiCombatActions4();
                     }
                  }
               }
               else if(this.downTo20Idle())
               {
                  if(_loc1_ < 4)
                  {
                     this.zenjiCombatActions0();
                  }
                  if(_loc1_ >= 4 && _loc1_ < 10)
                  {
                     this.zenjiCombatActions1();
                  }
                  if(_loc1_ >= 10 && _loc1_ < 16)
                  {
                     this.zenjiCombatActions2();
                  }
                  if(_loc1_ >= 16 && _loc1_ < 19)
                  {
                     if(player.lust > player.maxLust() * 0.7)
                     {
                        this.zenjiCombatActions3();
                     }
                     else
                     {
                        _loc1_ = rand(20);
                        if(_loc1_ < 10)
                        {
                           this.zenjiCombatActions0();
                        }
                        if(_loc1_ >= 10 && _loc1_ < 14)
                        {
                           this.zenjiCombatActions1();
                        }
                        if(_loc1_ >= 14 && _loc1_ < 18)
                        {
                           this.zenjiCombatActions2();
                        }
                        if(_loc1_ == 18 || _loc1_ == 19)
                        {
                           this.zenjiCombatActions4();
                        }
                     }
                  }
                  if(_loc1_ == 19)
                  {
                     this.zenjiCombatActions4();
                  }
               }
               else
               {
                  if(_loc1_ < 10)
                  {
                     this.zenjiCombatActions0();
                  }
                  if(_loc1_ >= 10 && _loc1_ < 14)
                  {
                     this.zenjiCombatActions1();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.zenjiCombatActions2();
                  }
                  if(_loc1_ == 17 || _loc1_ == 18)
                  {
                     if(player.lust > player.maxLust() * 0.7)
                     {
                        this.zenjiCombatActions3();
                     }
                     else
                     {
                        _loc1_ = rand(20);
                        if(_loc1_ < 10)
                        {
                           this.zenjiCombatActions0();
                        }
                        if(_loc1_ >= 10 && _loc1_ < 14)
                        {
                           this.zenjiCombatActions1();
                        }
                        if(_loc1_ >= 14 && _loc1_ < 18)
                        {
                           this.zenjiCombatActions2();
                        }
                        if(_loc1_ == 18 || _loc1_ == 19)
                        {
                           this.zenjiCombatActions4();
                        }
                     }
                  }
                  if(_loc1_ == 19)
                  {
                     this.zenjiCombatActions4();
                  }
               }
            }
         }
         else
         {
            outputText("Zenji readies his spear, wedging himself between you and your opponent, \"<i>¡Si quieres lastimar [name], tendrás que pasar por mí!</i>\"\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerZenji,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Zenji" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Zenji" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Zenji" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function zenjiCombatActions0() : void
      {
         outputText("Zenji remains fixated on your opponent, ready to deflect their blows.\n\n");
         player.addStatusValue(StatusEffects.CombatFollowerZenji,4,1);
      }
      
      public function zenjiCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerZenji);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerZenji);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Seeing an opening, Zenji thrusts his spear at [themonster]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function zenjiCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerZenji);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerZenji);
         _loc1_ += scalingBonusStrengthCompanion() * 3.5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Zenji charges at [themonster] with his spear in a feint before bashing them with his tusks. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText(" [Themonster]");
         if(monster.hasPerk(PerkLib.Resolute) || rand(4) == 0)
         {
            outputText(" remains focused despite Zenji’s brutal strikes");
         }
         else
         {
            monster.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
            outputText(" seems disoriented for a moment");
         }
         outputText(".\n\n");
      }
      
      public function zenjiCombatActions3() : void
      {
         outputText("Zenji turns around to you, gripping you by the shoulders and giving you a firm shake. \"<i>Snap out of it [name]! ");
         if(silly())
         {
            outputText("If you keep dis up, no more sex after dis fight! I mean it dis time");
         }
         else
         {
            outputText("Remained focused, don’t give in");
         }
         outputText("!</i>\"\n\n");
         dynStats("lust",-(player.maxLust() * 0.25));
      }
      
      public function zenjiCombatActions4() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerZenji);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerZenji);
         _loc1_ += scalingBonusStrengthCompanion() * 2;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("Zenji charges at [themonster], knocking them down and pinning them beneath him with his spear. ");
         doMinionPhysDamage(_loc1_,true,true);
         if(!monster.hasPerk(PerkLib.Resolute))
         {
            outputText(" Zenji has [themonster] pinned beneath him. \"<i>And stay down!</i>\" Zenji shouts.\n\n");
            monster.createStatusEffect(StatusEffects.Stunned,1,0,0,0);
         }
         else
         {
            outputText(" Zenji has [themonster] pinned beneath him. \"<i>And stay down!</i>\" Zenji shouts. [Themonster] struggles beneath him before finally shaking him off.\n\n");
         }
      }
      
      public function zenjiCombatActions5() : void
      {
         outputText("Seeing your injuries, Zenji quickly rushes to your side, \"<i>It’s okay [name]... I’m here for you…</i>\" he says, wrapping you within his arms, completely shielding you from your enemies. ");
         outputText("\"<i>It’s… okay… I won’t let them hurt you… I will endure it all for you so you don’t have to. I’d do anything for you.</i>\" He gently rubs a hand over your wounds, helping you recover slightly.\n\n");
         pc.HPChange(Math.round(player.maxHP() * 0.15),true,false);
         player.addStatusValue(StatusEffects.CombatFollowerZenji,3,1);
         if(player.statusEffectv3(StatusEffects.CombatFollowerZenji) == 1)
         {
            outputText(" Zenji remains weary, but he stands as if he were completely unaffected by the physical trauma he just endured.");
         }
         else
         {
            outputText("Zenji seems much worse for wear after protecting you, \"<i>I’m fine.</i>\" he mumbles, but it’s apparent that he’s sustained heavy damage.");
         }
      }
      
      public function tyrantiaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerTyrantia) > 0)
         {
            if(monster.hasStatusEffect(StatusEffects.PouncedByCompanion))
            {
               this.tyrantiaCombatActions1();
            }
            else
            {
               _loc1_ = rand(20);
               if(this.downTo01Idle())
               {
                  if(rand(100) == 0)
                  {
                     this.tyrantiaCombatActions0();
                  }
                  else
                  {
                     if(_loc1_ < 5)
                     {
                        this.tyrantiaCombatActions1();
                     }
                     if(_loc1_ >= 5 && _loc1_ < 10)
                     {
                        this.tyrantiaCombatActions2();
                     }
                     if(_loc1_ >= 10 && _loc1_ < 15)
                     {
                        this.tyrantiaCombatActions3();
                     }
                     if(_loc1_ >= 15)
                     {
                        this.tyrantiaCombatActions4();
                     }
                  }
               }
               else if(this.downTo20Idle())
               {
                  if(_loc1_ < 4)
                  {
                     this.tyrantiaCombatActions0();
                  }
                  if(_loc1_ >= 4 && _loc1_ < 11)
                  {
                     this.tyrantiaCombatActions1();
                  }
                  if(_loc1_ >= 11 && _loc1_ < 16)
                  {
                     this.tyrantiaCombatActions2();
                  }
                  if(_loc1_ >= 16 && _loc1_ < 19)
                  {
                     this.tyrantiaCombatActions3();
                  }
                  if(_loc1_ == 19)
                  {
                     this.tyrantiaCombatActions4();
                  }
               }
               else
               {
                  if(_loc1_ < 10)
                  {
                     this.tyrantiaCombatActions0();
                  }
                  if(_loc1_ >= 10 && _loc1_ < 14)
                  {
                     this.tyrantiaCombatActions1();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.tyrantiaCombatActions2();
                  }
                  if(_loc1_ == 17 || _loc1_ == 18)
                  {
                     this.tyrantiaCombatActions3();
                  }
                  if(_loc1_ == 19)
                  {
                     this.tyrantiaCombatActions4();
                  }
               }
            }
         }
         else
         {
            outputText("You hold on as Tyrantia wheels about, facing [themonster] with a grin on her face. \"<i>You want to fight us?!</i>\" She brandishes her Dick, keeping her upper body between [themonster] and you. \"<i>Let’s GO!</i>\" ");
            outputText("Her horns spill darkness, and you ready yourself for battle. Tyrantia instinctively shields you with her body, and you can’t help but feel a bit of affection for the giantess. You watch as several stone spears, duplicates of her Phalluspear, rise from the ground.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerTyrantia,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_0] == "Tyrantia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Tyrantia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Tyrantia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Tyrantia" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function tyrantiaCombatActions0() : void
      {
         outputText("Your Drider companion stares at the [themonster], making no movements towards them.\n\n");
      }
      
      public function tyrantiaCombatActions1() : void
      {
         outputText("Tyrantia’s Dick is thrust into the [themonster]. ");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerTyrantia);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerTyrantia);
         var _loc3_:Number = Math.round(225 + monster.lib + monster.sens + monster.cor);
         _loc1_ += scalingBonusStrengthCompanion() * 7.5;
         _loc2_ *= 3;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         doMinionPhysDamage(_loc1_,true,true);
         doMinionPhysDamage(_loc1_,true,true);
         doMinionPhysDamage(_loc1_,true,true);
         monster.teased(Math.round(monster.lustVuln * _loc3_));
         outputText("\n\n");
      }
      
      public function tyrantiaCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerTyrantia);
         _loc1_ += scalingBonusStrengthCompanion() * 10;
         outputText("Tyrantia bowls over [themonster] with a mighty roar, then slams her steel-coated front legs down into the [themonster]’s luckless frame, pinning them in place as they bleed profusely. ");
         if(rand(2) == 0)
         {
            outputText("Tyrantia’s front limbs are brought up and back down, getting a cry of pain from [themonster]. She lets loose a cheerful war cry, stabbing down again. [Themonster] is pinned for now.");
            monster.createStatusEffect(StatusEffects.PouncedByCompanion,2 + rand(2),0,0,0);
         }
         else
         {
            outputText("To your surprise, Tyrantia flinches, backing off from [themonster]. They fight their way to their feet, and take a fighting stance.");
         }
         if(!monster.isImmuneToBleed())
         {
            if(monster.hasStatusEffect(StatusEffects.Hemorrhage2))
            {
               monster.addStatusValue(StatusEffects.Hemorrhage2,1,1);
            }
            else
            {
               monster.createStatusEffect(StatusEffects.Hemorrhage2,3,0.1,0,0);
            }
         }
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function tyrantiaCombatActions3() : void
      {
         var _loc1_:Number = player.statusEffectv3(StatusEffects.CombatFollowerTyrantia);
         _loc1_ += scalingBonusIntelligenceCompanion() * 7.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(monster.hasStatusEffect(StatusEffects.AcidDoT))
         {
            monster.addStatusValue(StatusEffects.AcidDoT,1,1);
            monster.addStatusValue(StatusEffects.AcidDoT,3,1);
         }
         else
         {
            monster.createStatusEffect(StatusEffects.AcidDoT,4,0.02,1,0);
         }
         outputText("Tyrantia turns her body around, spraying her acidic goop at the enemy. ");
         doMinionAcidDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function tyrantiaCombatActions4() : void
      {
         var _loc1_:Number = Math.round((225 + monster.lib + monster.sens + monster.cor) * 4);
         monster.statStore.addBuffObject({"spe":-30},"Web",{"text":"Web"});
         outputText("Tyrantia rushes forward, biting [themonster] and sinking her fangs into it. [Themonster] manages to get loose, but not before their blood coats her fangs. [Themonster] looks woozy, and slightly horny. ");
         monster.teased(Math.round(monster.lustVuln * _loc1_));
         outputText("\n\n");
      }
      
      public function tyrantiaCombatActions5() : void
      {
         outputText("Your Drider companion stares at the [enemy], making no movements towards them.\n\n");
      }
      
      public function kihaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerKiha) > 0)
         {
            _loc1_ = rand(20);
            if(player.hasPerk(PerkLib.MotivationEx) || player.hasStatusEffect(StatusEffects.FrenziedKiha))
            {
               if(rand(100) == 0)
               {
                  this.kihaCombatActions0();
               }
               else
               {
                  if(_loc1_ < 9)
                  {
                     this.kihaCombatActions1();
                  }
                  if(_loc1_ >= 9 && _loc1_ < 14)
                  {
                     this.kihaCombatActions2();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.kihaCombatActions3();
                  }
                  if(_loc1_ >= 17)
                  {
                     this.kihaCombatActions4();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.kihaCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 12)
               {
                  this.kihaCombatActions1();
               }
               if(_loc1_ >= 12 && _loc1_ < 15)
               {
                  this.kihaCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 18)
               {
                  this.kihaCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.kihaCombatActions4();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.kihaCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  this.kihaCombatActions1();
               }
               if(_loc1_ == 14 || _loc1_ == 15)
               {
                  this.kihaCombatActions2();
               }
               if(_loc1_ == 16 || _loc1_ == 17)
               {
                  this.kihaCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.kihaCombatActions4();
               }
            }
         }
         else
         {
            outputText("Kiha readies her axe, small spurts of flame escaping her nostrils as she stares down your opponent.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerKiha,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_0] == "Kiha" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Kiha" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Kiha" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Kiha" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function kihaCombatActions0() : void
      {
         outputText("Kiha remains steady, ready to smash away any blows [themonster] might throw.\n\n");
      }
      
      public function kihaCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerKiha);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerKiha);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(player.hasStatusEffect(StatusEffects.FrenziedKiha))
         {
            _loc1_ *= 1 + player.statusEffectv1(StatusEffects.FrenziedKiha) * 0.2;
         }
         outputText("Seeing an opening, Kiha swings her battleaxe, smashing [themonster]. ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function kihaCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerKiha);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(player.hasStatusEffect(StatusEffects.FrenziedKiha))
         {
            _loc1_ *= (1 + player.statusEffectv1(StatusEffects.FrenziedKiha) * 0.2) * 5;
         }
         outputText("Kiha throws her trusty weapon into the sodden ground, building up balls of flame around her fists.  She runs towards [themonster], launching herself into action with a flurry of punches. ");
         doMinionFireDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function kihaCombatActions3() : void
      {
         outputText("Kiha throws her arms back and roars, exhaling a swirling tornado of fire directly at [themonster]!\n");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerKiha);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         if(player.hasStatusEffect(StatusEffects.FrenziedKiha))
         {
            _loc1_ *= (1 + player.statusEffectv1(StatusEffects.FrenziedKiha) * 0.2) * 5;
         }
         doMinionFireDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function kihaCombatActions4() : void
      {
         outputText("She supports the axe on a shoulder, cracking her neck and arching her back to stretch herself, giving [themonster] an unintended show.  ");
         if(monster.lustVuln > 0)
         {
            monster.teased(monster.lib / 4,true);
         }
         outputText("\n\n");
      }
      
      public function galiaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerGalia) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerGalia,4,1);
         }
      }
      
      public function galiaCombatActions0() : void
      {
      }
      
      public function galiaCombatActions1() : void
      {
      }
      
      public function galiaCombatActions2() : void
      {
      }
      
      public function stellaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerStella) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerStella,4,1);
         }
      }
      
      public function stellaCombatActions0() : void
      {
      }
      
      public function stellaCombatActions1() : void
      {
      }
      
      public function stellaCombatActions2() : void
      {
      }
      
      public function sythrilCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerSythril) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerSythril,4,1);
         }
      }
      
      public function sythrilCombatActions0() : void
      {
      }
      
      public function sythrilCombatActions1() : void
      {
      }
      
      public function sythrilCombatActions2() : void
      {
      }
      
      public function ecihtelCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerEcihtel) > 0)
         {
            _loc1_ = rand(20);
            if(_loc1_ < 10)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 10 && _loc1_ < 14)
            {
               outputText("\n\n");
            }
            if(_loc1_ >= 14 && _loc1_ < 17)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 17 || _loc1_ == 18)
            {
               outputText("\n\n");
            }
            if(_loc1_ == 19)
            {
               outputText("\n\n");
            }
         }
         else
         {
            outputText("\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerEcihtel,4,1);
         }
      }
      
      public function ecihtelCombatActions0() : void
      {
      }
      
      public function ecihtelCombatActions1() : void
      {
      }
      
      public function ecihtelCombatActions2() : void
      {
      }
      
      public function midokaCombatActions() : void
      {
         var _loc1_:Number = NaN;
         if(player.statusEffectv4(StatusEffects.CombatFollowerMidoka) > 0)
         {
            _loc1_ = rand(20);
            if(this.downTo01Idle())
            {
               if(rand(100) == 0)
               {
                  this.midokaCombatActions0();
               }
               else
               {
                  if(_loc1_ < 9)
                  {
                     this.midokaCombatActions1();
                  }
                  if(_loc1_ >= 9 && _loc1_ < 14)
                  {
                     this.midokaCombatActions2();
                  }
                  if(_loc1_ >= 14 && _loc1_ < 17)
                  {
                     this.midokaCombatActions3();
                  }
                  if(_loc1_ >= 17)
                  {
                     this.midokaCombatActions4();
                  }
               }
            }
            else if(this.downTo20Idle())
            {
               if(_loc1_ < 4)
               {
                  this.midokaCombatActions0();
               }
               if(_loc1_ >= 4 && _loc1_ < 12)
               {
                  this.midokaCombatActions1();
               }
               if(_loc1_ >= 12 && _loc1_ < 15)
               {
                  this.midokaCombatActions2();
               }
               if(_loc1_ >= 15 && _loc1_ < 18)
               {
                  this.midokaCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.midokaCombatActions4();
               }
            }
            else
            {
               if(_loc1_ < 10)
               {
                  this.midokaCombatActions0();
               }
               if(_loc1_ >= 10 && _loc1_ < 14)
               {
                  this.midokaCombatActions1();
               }
               if(_loc1_ == 14 || _loc1_ == 15)
               {
                  this.midokaCombatActions2();
               }
               if(_loc1_ == 16 || _loc1_ == 17)
               {
                  this.midokaCombatActions3();
               }
               if(_loc1_ == 18 || _loc1_ == 19)
               {
                  this.midokaCombatActions4();
               }
            }
         }
         else
         {
            outputText("Midoka her fists as she stares down your opponent.\n\n");
            player.addStatusValue(StatusEffects.CombatFollowerMidoka,4,1);
         }
         if(flags[kFLAGS.PLAYER_COMPANION_0] == "Midoka" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_0_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_1] == "Midoka" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_1_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_2] == "Midoka" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_2_ACTION] = 1;
         }
         if(flags[kFLAGS.PLAYER_COMPANION_3] == "Midoka" && flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] != 1)
         {
            flags[kFLAGS.IN_COMBAT_PLAYER_COMPANION_3_ACTION] = 1;
         }
         if(monster.HP <= monster.minHP() || monster.lust >= monster.maxOverLust())
         {
            enemyAI();
         }
      }
      
      public function midokaCombatActions0() : void
      {
         outputText("Midoka remains steady, ready to deflect away any blows [themonster] might throw.\n\n");
      }
      
      public function midokaCombatActions1() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerMidoka);
         var _loc2_:Number = player.statusEffectv2(StatusEffects.CombatFollowerMidoka);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         if(_loc2_ < 51)
         {
            _loc1_ *= 1 + _loc2_ * 0.01;
         }
         else if(_loc2_ >= 51 && _loc2_ < 101)
         {
            _loc1_ *= 1.5 + (_loc2_ - 50) * 0.015;
         }
         else if(_loc2_ >= 101 && _loc2_ < 151)
         {
            _loc1_ *= 2.25 + (_loc2_ - 100) * 0.02;
         }
         else if(_loc2_ >= 151 && _loc2_ < 201)
         {
            _loc1_ *= 3.25 + (_loc2_ - 150) * 0.025;
         }
         else if(_loc2_ >= 201 && _loc2_ < 251)
         {
            _loc1_ *= 5.5 + (_loc2_ - 200) * 0.03;
         }
         else if(_loc2_ >= 251 && _loc2_ < 301)
         {
            _loc1_ *= 7 + (_loc2_ - 250) * 0.035;
         }
         else if(_loc2_ >= 301 && _loc2_ < 351)
         {
            _loc1_ *= 8.75 + (_loc2_ - 300) * 0.04;
         }
         else if(_loc2_ >= 351 && _loc2_ < 401)
         {
            _loc1_ *= 10.75 + (_loc2_ - 350) * 0.045;
         }
         else
         {
            _loc1_ *= 13 + (_loc2_ - 400) * 0.05;
         }
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("[midokaname] attack 1 ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function midokaCombatActions2() : void
      {
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerMidoka);
         _loc1_ += scalingBonusStrengthCompanion() * 2.5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         outputText("[midokaname] attack 2 ");
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function midokaCombatActions3() : void
      {
         outputText("[midokaname] attack 3\n");
         var _loc1_:Number = player.statusEffectv1(StatusEffects.CombatFollowerMidoka);
         _loc1_ += scalingBonusStrengthCompanion() * 5;
         _loc1_ = Math.round(_loc1_ * this.increasedEfficiencyOfAttacks());
         doMinionPhysDamage(_loc1_,true,true);
         outputText("\n\n");
      }
      
      public function midokaCombatActions4() : void
      {
         outputText("[midokaname] tease ");
         if(monster.lustVuln > 0)
         {
            monster.teased(monster.lib / 5,true);
         }
         outputText("\n\n");
      }
   }
}

