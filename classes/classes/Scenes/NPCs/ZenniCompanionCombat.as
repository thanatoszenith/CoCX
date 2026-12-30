package classes.Scenes.NPCs
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Scenes.Combat.BaseCombatContent;
   import classes.Scenes.SceneLib;
   
   public class ZenniCompanionCombat extends BaseCombatContent
   {
      
      private var round:int = 0;
      
      private var lastSignature:int = -10;
      
      private var lastRenewal:int = -10;
      
      private var lastEyes:int = -10;
      
      private var lastSynthesis:int = -10;
      
      private var lastMove:int = -1;
      
      private var moveEvidence:Array = [1,1,1,1,1,1,1];
      
      private var moveTrials:Array = [0,0,0,0,0,0,0];
      
      private var tacticScores:Array = [1.3,1.15,1.2,1.05,1.15,0.25,1.1];
      
      private var exploratoryMoves:Array = [];
      
      private var turnDamage:Number = 0;
      
      public function ZenniCompanionCombat()
      {
         super();
      }
      
      public function resetForBattle() : void
      {
         this.round = 0;
         this.lastSignature = -10;
         this.lastRenewal = -10;
         this.lastEyes = -10;
         this.lastSynthesis = -10;
         this.lastMove = -1;
         var _loc1_:int = 0;
         while(_loc1_ < 7)
         {
            this.moveEvidence[_loc1_] = 1;
            this.moveTrials[_loc1_] = 0;
            _loc1_++;
         }
         this.exploratoryMoves.length = 0;
      }
      
      private function stillFighting() : Boolean
      {
         return monster != null && monster.HP > monster.minHP();
      }
      
      private function effect(param1:int, param2:int) : void
      {
         if(this.stillFighting())
         {
            ZenniCombatEffects.attemptMonster(monster,param1,param2);
         }
      }
      
      private function effectiveWis(param1:ZenniBoss) : Number
      {
         return param1.wis + SceneLib.zenniScene.partyMysticBonus();
      }
      
      private function bodyPower(param1:Number) : Number
      {
         return Math.round(param1 * SceneLib.zenniScene.partyAttackModifier());
      }
      
      private function zenniHit(param1:Number, param2:String) : void
      {
         if(!this.stillFighting() || isNaN(param1) || param1 <= 0)
         {
            return;
         }
         var _loc3_:Number = this.bodyPower(param1);
         if(param2 == "phys")
         {
            if(monster.hasPerk(PerkLib.EnemyGhostType) || monster.hasPerk(PerkLib.PhysicalDamageResistance))
            {
               return;
            }
            _loc3_ *= Math.max(0.2,Math.min(1,(100 - monster.armorDef) / 100));
         }
         else if(param2 == "magic" || param2 == "psychic")
         {
            _loc3_ *= Math.max(0.01,monster.damageMagicalPercent() / 100);
         }
         var _loc4_:Number = monster.damageReductionBasedOnDifficulty();
         if(_loc4_ > 1)
         {
            _loc3_ /= _loc4_;
         }
         if(flags[kFLAGS.NEW_GAME_PLUS_LEVEL] > 0)
         {
            _loc3_ *= combat.doDamageAscensionModifer();
         }
         if(monster.hasStatusEffect(StatusEffects.TranscendentSoulField))
         {
            _loc3_ /= Math.max(1,monster.statusEffectv1(StatusEffects.TranscendentSoulField));
         }
         if(monster.hasStatusEffect(StatusEffects.ATranscendentSoulField))
         {
            _loc3_ /= Math.max(1,monster.statusEffectv1(StatusEffects.ATranscendentSoulField));
         }
         if(monster.hasStatusEffect(StatusEffects.IceArmor) && param2 == "phys")
         {
            _loc3_ *= 0.1;
         }
         if(monster.hasStatusEffect(StatusEffects.DefendMonsterVer))
         {
            _loc3_ *= Math.max(0,1 - monster.statusEffectv2(StatusEffects.DefendMonsterVer));
         }
         _loc3_ = Math.max(1,Math.round(_loc3_));
         switch(param2)
         {
            case "phys":
               _loc3_ = monster.doDamageBefore(_loc3_);
               break;
            case "magic":
               _loc3_ = monster.doMagicDamageBefore(_loc3_);
               break;
            case "fire":
               _loc3_ = monster.doFireDamageBefore(_loc3_);
               break;
            case "ice":
               _loc3_ = monster.doIceDamageBefore(_loc3_);
               break;
            case "lightning":
               _loc3_ = monster.doLightningDamageBefore(_loc3_);
               break;
            case "water":
               _loc3_ = monster.doWaterDamageBefore(_loc3_);
               break;
            case "earth":
               _loc3_ = monster.doEarthDamageBefore(_loc3_);
               break;
            case "wind":
               _loc3_ = monster.doWindDamageBefore(_loc3_);
               break;
            case "dark":
               _loc3_ = monster.doDarknessDamageBefore(_loc3_);
               break;
            case "poison":
               _loc3_ = monster.doPoisonDamageBefore(_loc3_);
               break;
            case "acid":
               _loc3_ = monster.doAcidDamageBefore(_loc3_);
               break;
            case "psychic":
               _loc3_ = monster.doPsychicDamageBefore(_loc3_);
         }
         if(_loc3_ <= 0)
         {
            return;
         }
         var _loc5_:Number = monster.HP;
         switch(param2)
         {
            case "phys":
               monster.takePhysDamage(_loc3_);
               break;
            case "magic":
               monster.takeMagicDamage(_loc3_);
               break;
            case "fire":
               monster.takeFireDamage(_loc3_);
               break;
            case "ice":
               monster.takeIceDamage(_loc3_);
               break;
            case "lightning":
               monster.takeLightningDamage(_loc3_);
               break;
            case "water":
               monster.takeWaterDamage(_loc3_);
               break;
            case "earth":
               monster.takeEarthDamage(_loc3_);
               break;
            case "wind":
               monster.takeWindDamage(_loc3_);
               break;
            case "dark":
               monster.takeDarknessDamage(_loc3_);
               break;
            case "poison":
               monster.takePoisonDamage(_loc3_);
               break;
            case "acid":
               monster.takeAcidDamage(_loc3_);
               break;
            case "psychic":
               monster.takePsychicDamage(_loc3_);
         }
         this.turnDamage += Math.max(0,_loc5_ - monster.HP);
      }
      
      private function hitPhys(param1:Number) : void
      {
         this.zenniHit(param1,"phys");
      }
      
      private function hitMagic(param1:Number) : void
      {
         this.zenniHit(param1,"magic");
      }
      
      private function hitFire(param1:Number) : void
      {
         this.zenniHit(param1,"fire");
      }
      
      private function hitIce(param1:Number) : void
      {
         this.zenniHit(param1,"ice");
      }
      
      private function hitLightning(param1:Number) : void
      {
         this.zenniHit(param1,"lightning");
      }
      
      private function hitWater(param1:Number) : void
      {
         this.zenniHit(param1,"water");
      }
      
      private function hitEarth(param1:Number) : void
      {
         this.zenniHit(param1,"earth");
      }
      
      private function hitWind(param1:Number) : void
      {
         this.zenniHit(param1,"wind");
      }
      
      private function hitDark(param1:Number) : void
      {
         this.zenniHit(param1,"dark");
      }
      
      private function hitPoison(param1:Number) : void
      {
         this.zenniHit(param1,"poison");
      }
      
      private function hitAcid(param1:Number) : void
      {
         this.zenniHit(param1,"acid");
      }
      
      private function hitPsychic(param1:Number) : void
      {
         this.zenniHit(param1,"psychic");
      }
      
      private function chooseMove(param1:Boolean) : int
      {
         var _loc7_:Number = NaN;
         var _loc2_:Array = this.tacticScores;
         _loc2_[0] = 1.3;
         _loc2_[1] = 1.15;
         _loc2_[2] = 1.2;
         _loc2_[3] = 1.05;
         _loc2_[4] = 1.15;
         _loc2_[5] = 0.25;
         _loc2_[6] = 1.1;
         if(monster.monsterIsBleeding())
         {
            _loc2_[0] += 1;
            _loc2_[6] += 0.65;
         }
         if(monster.monsterIsPoisoned())
         {
            _loc2_[1] += 0.55;
            _loc2_[6] += 0.45;
         }
         if(monster.hasStatusEffect(StatusEffects.Blind))
         {
            _loc2_[0] += 0.9;
         }
         if(monster.hasStatusEffect(StatusEffects.BurnDoT))
         {
            _loc2_[6] += 0.65;
         }
         if(monster.monsterIsStunned())
         {
            _loc2_[4] -= 1.35;
         }
         var _loc3_:Number = SceneLib.zenniScene.partyHP() / Math.max(1,SceneLib.zenniScene.partyMaxHP());
         if(_loc3_ < 0.3)
         {
            _loc2_[5] += 3.8;
         }
         else if(_loc3_ < 0.55)
         {
            _loc2_[5] += 1.5;
         }
         if(this.round - this.lastSignature < 5)
         {
            _loc2_[2] = -500;
         }
         if(this.round - this.lastEyes < 6)
         {
            _loc2_[4] = -500;
         }
         if(this.round - this.lastRenewal < 4 || _loc3_ > 0.98)
         {
            _loc2_[5] = -500;
         }
         if(this.round - this.lastSynthesis < 3)
         {
            _loc2_[6] = -500;
         }
         var _loc4_:int = 0;
         while(_loc4_ < 7)
         {
            if(_loc2_[_loc4_] >= 0)
            {
               if(_loc4_ != 5 && this.moveTrials[_loc4_] > 0)
               {
                  _loc2_[_loc4_] += (Number(this.moveEvidence[_loc4_]) - 1) * 1.1;
               }
               if(_loc4_ == this.lastMove)
               {
                  _loc2_[_loc4_] -= 1.25;
               }
            }
            _loc4_++;
         }
         if(rand(100) < (param1 ? 12 : 28))
         {
            this.exploratoryMoves.length = 0;
            _loc4_ = 0;
            while(_loc4_ < 7)
            {
               if(_loc2_[_loc4_] > -100)
               {
                  this.exploratoryMoves.push(_loc4_);
               }
               _loc4_++;
            }
            return this.exploratoryMoves[rand(this.exploratoryMoves.length)];
         }
         var _loc5_:int = 0;
         var _loc6_:Number = -999;
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            _loc7_ = rand(100) * 0.005;
            if(_loc2_[_loc4_] + _loc7_ > _loc6_)
            {
               _loc6_ = _loc2_[_loc4_] + _loc7_;
               _loc5_ = _loc4_;
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      private function recordMove(param1:int, param2:Number, param3:ZenniBoss) : void
      {
         if(param1 < 0 || param1 >= 7 || param1 == 5)
         {
            return;
         }
         var _loc4_:Number = Math.max(0,param2 - monster.HP);
         var _loc5_:Number = Math.max(1,(param3.str + param3.inte + this.effectiveWis(param3)) * 0.24);
         var _loc6_:Number = Math.min(2.5,_loc4_ / _loc5_);
         var _loc7_:Number = Number(this.moveTrials[param1]);
         this.moveEvidence[param1] = (Number(this.moveEvidence[param1]) * Math.min(_loc7_,3) + _loc6_) / (Math.min(_loc7_,3) + 1);
         this.moveTrials[param1] = _loc7_ + 1;
      }
      
      private function venom(param1:ZenniBoss, param2:Boolean, param3:Number) : void
      {
         this.hitPhys(param3);
         var _loc4_:Number = Math.round(param1.inte * 0.065);
         this.hitPoison(Math.round(_loc4_ * 1.8));
         this.hitAcid(Math.round(_loc4_ * 1.3));
         if(param2)
         {
            this.hitFire(_loc4_);
            this.hitIce(_loc4_);
            this.hitLightning(_loc4_);
            this.hitWater(_loc4_);
            this.hitEarth(_loc4_);
            this.hitWind(_loc4_);
            this.hitDark(_loc4_);
         }
         this.effect(0,param2 ? 75 : 45);
         if(param2)
         {
            this.effect(9,35);
         }
         if(this.stillFighting() && !monster.statStore.hasBuff("ZenniToxin"))
         {
            monster.buff("ZenniToxin").withText("Composite Venom").addSpe(-6).combatTemporary(2);
         }
      }
      
      private function pounce(param1:ZenniBoss, param2:Boolean) : void
      {
         outputText("Zenni rushes across the battlefield, her wings beating once to carry all four claws into the attack. ");
         this.venom(param1,param2,param1.str * 0.7 + param1.weaponAttack);
         this.effect(1,param2 ? 60 : 35);
         this.hitWind(Math.round(this.effectiveWis(param1) * 0.18));
         this.hitFire(Math.round(param1.inte * 0.18));
      }
      
      private function sweep(param1:ZenniBoss, param2:Boolean) : void
      {
         outputText(param2 ? "Zenni sweeps her heavy tail low, then drives the huge stinger toward the opening in [themonster]\'s guard. " : "Zenni pivots and brings both lower hands around in a venomous claw sweep, the claws cutting low from either side. ");
         this.venom(param1,param2,param1.str * 0.65 + param1.weaponAttack);
         this.effect(3,param2 ? 65 : 35);
         if(this.stillFighting() && !monster.statStore.hasBuff("ZenniSweep"))
         {
            monster.buff("ZenniSweep").withText(param2 ? "Stinger Sweep" : "Claw Sweep").addSpe(-10).combatTemporary(2);
         }
      }
      
      private function breathstorm(param1:ZenniBoss, param2:Boolean) : void
      {
         var _loc3_:Number = Math.round((param1.inte + this.effectiveWis(param1)) * 0.105);
         if(!param2)
         {
            outputText("Zenni opens her wings and sends a wave of fire and heated wind across [themonster]. ");
            this.hitFire(_loc3_ * 1.6);
            this.hitWind(_loc3_ * 0.6);
            this.effect(2,45);
            return;
         }
         outputText("Zenni\'s wings flare. Fire, frost, lightning, and biting mist twist around [themonster] as a piercing note carries through the attack. ");
         this.hitFire(_loc3_);
         this.hitIce(_loc3_);
         this.hitLightning(_loc3_);
         this.hitWater(_loc3_);
         this.hitEarth(_loc3_);
         this.hitWind(_loc3_);
         this.hitDark(_loc3_);
         this.hitAcid(_loc3_);
         this.hitPoison(_loc3_);
         this.hitMagic(_loc3_);
         this.effect(2,55);
         this.effect(4,45);
         if(flags[kFLAGS.ZENNI_DRAGON_SPECIAL] > 0)
         {
            outputText("White-gold fire cuts through the center of the storm. ");
            this.hitFire(Math.round(_loc3_ * 1.5));
         }
      }
      
      private function eye(param1:ZenniBoss, param2:Boolean, param3:int, param4:Boolean) : void
      {
         var _loc5_:Number = param4 ? 0.5 : 1;
         switch(param3)
         {
            case 0:
               if(this.stillFighting() && !monster.statStore.hasBuff("ZenniPredatorSight"))
               {
                  monster.buff("ZenniPredatorSight").withText("Predator\'s Sight").addSpe(param2 ? (param4 ? -6 : -15) : -4).combatTemporary(2);
               }
               break;
            case 1:
               if(this.stillFighting() && !monster.statStore.hasBuff("ZenniAnalysis"))
               {
                  monster.buff("ZenniAnalysis").withText("Anatomical Analysis").addTou(param2 ? (param4 ? -8 : -20) : -5).combatTemporary(2);
               }
               this.hitPhys(param1.str * 0.25 * _loc5_);
               break;
            case 2:
               SceneLib.zenniScene.partyActivateMysticSight();
               break;
            case 3:
               if(param2)
               {
                  this.hitMagic(param1.inte * 0.3 * _loc5_);
               }
               else
               {
                  this.hitPhys(param1.str * 0.12 * _loc5_);
               }
               break;
            case 4:
               if(this.stillFighting() && !monster.statStore.hasBuff("ZenniDominionMind"))
               {
                  monster.buff("ZenniDominionMind").withText(param2 ? "Dominion Gaze" : "Sixfold Analysis").addInt(param2 ? (param4 ? -5 : -12) : 0).addSpe(param2 ? 0 : -4).combatTemporary(2);
               }
               break;
            case 5:
               SceneLib.zenniScene.partyActivatePrediction();
         }
      }
      
      private function omnicast(param1:ZenniBoss, param2:Boolean) : void
      {
         outputText("All six of Zenni\'s eyes follow [themonster] at once, catching the small shifts in balance and movement that precede an attack. ");
         var _loc3_:int = 0;
         while(_loc3_ < 6)
         {
            this.eye(param1,param2,_loc3_,true);
            _loc3_++;
         }
         if(param2)
         {
            this.effect(10,25);
            this.effect(5,40);
         }
      }
      
      private function resonance(param1:ZenniBoss, param2:Boolean) : void
      {
         outputText(param2 ? "Zenni sounds a high, piercing note, then a deep roar. The two vibrations hit [themonster] together. " : "Zenni\'s engineered throat and wingbeats launch a crackling vibration. ");
         if(param2)
         {
            this.hitMagic(this.effectiveWis(param1) * 0.5);
            this.hitPsychic(this.effectiveWis(param1) * 0.25);
            this.effect(6,40);
            this.effect(7,35);
         }
         else
         {
            this.hitPhys(this.effectiveWis(param1) * 0.3);
         }
         this.hitWind(this.effectiveWis(param1) * 0.36);
         if(this.stillFighting() && !monster.statStore.hasBuff("ZenniResonanceMind"))
         {
            monster.buff("ZenniResonanceMind").withText("Resonant Cataclysm").addInt(param2 ? -12 : -5).combatTemporary(2);
         }
         if(this.stillFighting() && !monster.statStore.hasBuff("ZenniResonanceMove"))
         {
            monster.buff("ZenniResonanceMove").withText("Resonant Cataclysm").addSpe(param2 ? -10 : -5).combatTemporary(2);
         }
      }
      
      private function adaptation(param1:ZenniBoss, param2:Boolean) : void
      {
         var _loc3_:Number = SceneLib.zenniScene.healParty(SceneLib.zenniScene.partyMaxHP() * (param2 ? 0.15 : 0.1));
         SceneLib.zenniScene.partyActivateAdaptation();
         flags[kFLAGS.ZENNI_PARTY_GUARD] = 1;
         outputText("Zenni lowers all four hands and steadies her breathing. Torn tissue pulls back together; " + _loc3_ + " health returns as her tissue strengthens. ");
      }
      
      private function synthesis(param1:ZenniBoss, param2:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         if(param2)
         {
            if(monster.monsterIsBleeding())
            {
               _loc3_ = ZenniScaling.SYNTHESIS_BLEED;
            }
            else if(monster.hasStatusEffect(StatusEffects.BurnDoT))
            {
               _loc3_ = ZenniScaling.SYNTHESIS_BURN;
            }
            else if(monster.hasStatusEffect(StatusEffects.Blind))
            {
               _loc3_ = ZenniScaling.SYNTHESIS_BLIND;
            }
            else
            {
               _loc3_ = ZenniScaling.SYNTHESIS_DEFAULT;
            }
            outputText("Zenni catches three reagents between her lower hands. \"All right. Let us see if these agree.\" ");
            this.hitAcid(param1.inte * 0.22);
            this.hitPsychic(this.effectiveWis(param1) * 0.16);
            for each(_loc4_ in _loc3_)
            {
               this.effect(_loc4_,68);
            }
         }
         else
         {
            _loc5_ = ZenniScaling.PROTOTYPE_RECIPES[rand(ZenniScaling.PROTOTYPE_RECIPES.length)];
            outputText("Zenni shakes two reagents together. \"It looked good in my notes.\" She watches the mixture carefully. ");
            if(rand(100) < 15)
            {
               outputText("The mixture fizzes far too early. \"Ah. I need to change that ratio.\" ");
               this.hitAcid(param1.inte * 0.08);
               return;
            }
            this.hitPhys(param1.str * 0.2);
            this.hitAcid(param1.inte * 0.18);
            for each(_loc6_ in _loc5_)
            {
               this.effect(_loc6_,45);
            }
         }
      }
      
      public function rebirthRetaliation(param1:Boolean) : void
      {
         if(!this.stillFighting())
         {
            return;
         }
         var _loc2_:ZenniBoss = SceneLib.zenniScene.partyCombatBody();
         this.turnDamage = 0;
         this.hitFire(Math.round(_loc2_.inte * (param1 ? 0.3 : 0.18)));
         if(param1)
         {
            this.hitWind(Math.round(_loc2_.wis * 0.12));
         }
         if(this.turnDamage > 0)
         {
            outputText("Her rebirth flames deal " + Math.round(this.turnDamage) + " damage. ");
         }
         if(!this.stillFighting())
         {
            combat.monsterDefeatCheck();
         }
      }
      
      public function performZenniTurn() : void
      {
         if(!SceneLib.zenniScene.isTraveling() || !SceneLib.zenniScene.partyAlive() || !this.stillFighting() || monster is ZenniBoss)
         {
            return;
         }
         var _loc1_:Boolean = SceneLib.zenniScene.isPerfected();
         var _loc2_:ZenniBoss = SceneLib.zenniScene.partyCombatBody();
         ++this.round;
         if(_loc1_ && flags[kFLAGS.ZENNI_PARTY_PANDORA_USED] == 0)
         {
            flags[kFLAGS.ZENNI_PARTY_PANDORA_USED] = 1;
            outputText("Zenni spreads her burning wings and fixes all six eyes on [themonster]. Four hands set her reagents in motion. \"Pandora\'s Genesis. Try to keep up.\" ");
            ZenniCombatEffects.pandoraMonster(monster);
            return;
         }
         var _loc3_:int = this.chooseMove(_loc1_);
         this.lastMove = _loc3_;
         var _loc4_:Number = monster.HP;
         this.turnDamage = 0;
         switch(_loc3_)
         {
            case 0:
               this.pounce(_loc2_,_loc1_);
               break;
            case 1:
               this.sweep(_loc2_,_loc1_);
               break;
            case 2:
               this.lastSignature = this.round;
               this.breathstorm(_loc2_,_loc1_);
               break;
            case 3:
               this.resonance(_loc2_,_loc1_);
               break;
            case 4:
               this.lastEyes = this.round;
               this.omnicast(_loc2_,_loc1_);
               break;
            case 5:
               this.lastRenewal = this.round;
               this.adaptation(_loc2_,_loc1_);
               break;
            case 6:
               this.lastSynthesis = this.round;
               this.synthesis(_loc2_,_loc1_);
         }
         this.recordMove(_loc3_,_loc4_,_loc2_);
         if(int(flags[kFLAGS.ZENNI_FAMILY_ROUTE]) == 2 && flags[kFLAGS.ZENNI_SUBJECT_SYNTHESIS] > 0 && this.round % 3 == 0 && this.stillFighting())
         {
            outputText("Zenni releases a measured alchemical pulse from her Subject Synthesis reagent. ");
            this.hitAcid(_loc2_.inte * 0.12);
         }
         if(this.turnDamage > 0)
         {
            outputText(" Zenni deals " + Math.round(this.turnDamage) + " damage. ");
         }
         if(!this.stillFighting())
         {
            combat.monsterDefeatCheck();
         }
         outputText("\n\n");
      }
   }
}

