package classes.Scenes.NPCs
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Scenes.SceneLib;
   import classes.internals.*;
   
   public class ZenniBoss extends Monster
   {
      
      private var recruitmentTrial:Boolean = false;
      
      private var round:int = 0;
      
      private var perfect:Boolean = false;
      
      private var lastSignature:int = -10;
      
      private var lastRenewal:int = -10;
      
      private var lastEyes:int = -10;
      
      private var lastSynthesis:int = -10;
      
      private var rebirthUsed:Boolean = false;
      
      private var lastMove:int = -1;
      
      private var moveEvidence:Array = [1,1,1,1,1,1,1];
      
      private var moveTrials:Array = [0,0,0,0,0,0,0];
      
      private var tacticScores:Array = [1.3,1.15,1.2,1.05,1.15,0.25,1.1];
      
      private var exploratoryMoves:Array = [];
      
      public function ZenniBoss(param1:Boolean = false)
      {
         super();
         this.recruitmentTrial = param1;
         this.perfect = SceneLib.zenniScene.isPerfected();
         this.a = "";
         this.short = "Zenni";
         this.imageName = "zenni";
         this.long = this.perfect ? "Zenni sets her scaled, humanoid feet wide, five dark claws digging into the floor beneath each one. Dark brown plates cover her torso. Green, blue, violet, pink, and black scales run over four arms and both legs. Six differently colored eyes watch you beneath curved horns and short black hair streaked teal and magenta. Huge phoenix wings rise behind her, and her heavy manticore tail curves upward, its stinger poised to strike." : "Zenni faces you barefoot, four clawed hands visible through the sleeves of her altered white coat. Its split back makes room for two enormous crimson-and-gold phoenix wings. Small iridescent graft marks show against her deep brown skin. Beneath curved horns, six eyes of different colors follow your stance. She shifts her weight, five dark claws settling against the floor at the end of each humanoid foot.";
         createVagina(true,VaginaClass.WETNESS_NORMAL,VaginaClass.LOOSENESS_TIGHT);
         createCock(8,1.7,CockTypesEnum.HUMAN);
         createBreastRow(Appearance.breastCupInverse("C"));
         this.tallness = 74;
         this.drop = NO_DROP;
         var _loc2_:int = ZenniScaling.effectiveLevel(player.level,this.perfect);
         var _loc3_:Number = ZenniScaling.multiplier(player.level,this.perfect);
         initStrTouSpeInte(Math.round((this.perfect ? 1200 : 785) * _loc3_),Math.round((this.perfect ? 1250 : 780) * _loc3_),Math.round((this.perfect ? 1400 : 800) * _loc3_),Math.round((this.perfect ? 1250 : 850) * _loc3_));
         initWisLibSensCor(Math.round((this.perfect ? 1200 : 820) * _loc3_),250,100,50);
         this.weaponName = "claws";
         this.weaponVerb = "rakes";
         this.weaponAttack = Math.round((this.perfect ? 1350 : 920) * _loc3_);
         this.armorName = this.perfect ? "interlocking chimeric hide" : "reinforced laboratory coat";
         this.armorDef = Math.round((this.perfect ? 1750 : 1120) * _loc3_);
         this.armorMDef = Math.round((this.perfect ? 980 : 580) * _loc3_);
         this.bonusHP = Math.round((this.perfect ? 17000 : 10500) * _loc3_);
         this.lustVuln = this.perfect ? 0.1 : 0.25;
         this.level = _loc2_;
         this.gems = 0;
         this.createPerk(PerkLib.EnemyBossType,0,0,0,0);
         if(this.perfect)
         {
            this.createPerk(PerkLib.EnemyGodType,0,0,0,0);
         }
         this.createPerk(PerkLib.MonsterRegeneration,6.9,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyInitialStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiBasicStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyBasicStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiImprovedStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyImprovedStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiAdvancedStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyAdvancedStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiSuperiorStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySuperiorStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiPeerlessStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyPeerlessStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiEpicStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyEpicStage,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiImprovedStageEx,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiSuperiorStageEx,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodySemiEpicStageEx,0,0,0,0);
         this.createPerk(PerkLib.ChimericalBodyUltimateStage,0,0,0,0);
         checkMonster();
      }
      
      public function isRecruitmentTrial() : Boolean
      {
         return this.recruitmentTrial;
      }
      
      public function hasUsedPhoenixRebirth() : Boolean
      {
         return this.rebirthUsed;
      }
      
      private function selectTactic() : int
      {
         var _loc6_:Number = NaN;
         var _loc1_:Array = this.tacticScores;
         _loc1_[0] = 1.3;
         _loc1_[1] = 1.15;
         _loc1_[2] = 1.2;
         _loc1_[3] = 1.05;
         _loc1_[4] = 1.15;
         _loc1_[5] = 0.25;
         _loc1_[6] = 1.1;
         if(player.hasStatusEffect(StatusEffects.IzmaBleed))
         {
            _loc1_[0] += 1;
            _loc1_[6] += 0.65;
         }
         if(player.hasStatusEffect(StatusEffects.PoisonDoT))
         {
            _loc1_[1] += 0.55;
            _loc1_[6] += 0.45;
         }
         if(player.hasStatusEffect(StatusEffects.Blind))
         {
            _loc1_[0] += 0.9;
         }
         if(player.hasStatusEffect(StatusEffects.BurnDoT))
         {
            _loc1_[6] += 0.65;
         }
         if(player.hasStatusEffect(StatusEffects.Stunned))
         {
            _loc1_[4] -= 1.35;
         }
         var _loc2_:Number = maxHP();
         if(HP < _loc2_ * 0.3)
         {
            _loc1_[5] += 3.8;
         }
         else if(HP < _loc2_ * 0.55)
         {
            _loc1_[5] += 1.5;
         }
         if(this.round - this.lastSignature < 5)
         {
            _loc1_[2] = -500;
         }
         if(this.round - this.lastEyes < 6)
         {
            _loc1_[4] = -500;
         }
         if(this.round - this.lastRenewal < 4 || HP > _loc2_ * 0.98)
         {
            _loc1_[5] = -500;
         }
         if(this.round - this.lastSynthesis < 3)
         {
            _loc1_[6] = -500;
         }
         var _loc3_:int = 0;
         while(_loc3_ < 7)
         {
            if(_loc1_[_loc3_] >= 0)
            {
               if(_loc3_ != 5 && this.moveTrials[_loc3_] > 0)
               {
                  _loc1_[_loc3_] += (Number(this.moveEvidence[_loc3_]) - 1) * 1.1;
               }
               if(_loc3_ == this.lastMove)
               {
                  _loc1_[_loc3_] -= 1.25;
               }
            }
            _loc3_++;
         }
         if(rand(100) < (this.perfect ? 12 : 28))
         {
            this.exploratoryMoves.length = 0;
            _loc3_ = 0;
            while(_loc3_ < 7)
            {
               if(_loc1_[_loc3_] > -100)
               {
                  this.exploratoryMoves.push(_loc3_);
               }
               _loc3_++;
            }
            return this.exploratoryMoves[rand(this.exploratoryMoves.length)];
         }
         var _loc4_:int = 0;
         var _loc5_:Number = -999;
         _loc3_ = 0;
         while(_loc3_ < 7)
         {
            _loc6_ = rand(100) * 0.005;
            if(_loc1_[_loc3_] + _loc6_ > _loc5_)
            {
               _loc5_ = _loc1_[_loc3_] + _loc6_;
               _loc4_ = _loc3_;
            }
            _loc3_++;
         }
         return _loc4_;
      }
      
      private function recordTactic(param1:int, param2:Number) : void
      {
         if(param1 < 0 || param1 >= 7 || param1 == 5)
         {
            return;
         }
         var _loc3_:Number = Math.max(0,param2 - player.HP);
         var _loc4_:Number = Math.max(1,(str + inte + wis) * 0.24);
         var _loc5_:Number = Math.min(2.5,_loc3_ / _loc4_);
         var _loc6_:Number = Number(this.moveTrials[param1]);
         this.moveEvidence[param1] = (Number(this.moveEvidence[param1]) * Math.min(_loc6_,3) + _loc5_) / (Math.min(_loc6_,3) + 1);
         this.moveTrials[param1] = _loc6_ + 1;
      }
      
      private function combinedVenom(param1:Number) : void
      {
         player.takePhysDamage(Math.round(param1),true);
         var _loc2_:Number = Math.round(inte * 0.065);
         player.takePoisonDamage(Math.round(_loc2_ * 1.8),true);
         player.takeAcidDamage(Math.round(_loc2_ * 1.3),true);
         if(this.perfect)
         {
            player.takeFireDamage(_loc2_,true);
            player.takeIceDamage(_loc2_,true);
            player.takeLightningDamage(_loc2_,true);
            player.takeWaterDamage(_loc2_,true);
            player.takeEarthDamage(_loc2_,true);
            player.takeWindDamage(_loc2_,true);
            player.takeDarknessDamage(_loc2_,true);
         }
         ZenniCombatEffects.attemptPlayer(0,this.perfect ? 75 : 45);
         if(this.perfect)
         {
            ZenniCombatEffects.attemptPlayer(9,35);
         }
         if(!player.statStore.hasBuff("ZenniToxin"))
         {
            player.buff("ZenniToxin").withText("Composite Venom").addSpe(-6).combatTemporary(2);
         }
      }
      
      private function chromaticBreathstorm() : void
      {
         outputText(this.perfect ? "Zenni draws a breath and opens her wings. Fire surges first; then frost, lightning, corrosive mist, and grit-laden wind twist into a single violent stream. A high, steady note runs beneath it, shaking the air around you. " : "Zenni beats her wings once and sends a sheet of fire and scorching wind rushing toward you. ");
         var _loc1_:Number = Math.round((inte + wis) * 0.105);
         if(!this.perfect)
         {
            player.takeFireDamage(_loc1_ * 1.6,true);
            player.takeWindDamage(_loc1_ * 0.6,true);
            ZenniCombatEffects.attemptPlayer(2,45);
            return;
         }
         player.takeFireDamage(_loc1_,true);
         player.takeIceDamage(_loc1_,true);
         player.takeLightningDamage(_loc1_,true);
         player.takeWaterDamage(_loc1_,true);
         player.takeEarthDamage(_loc1_,true);
         player.takeWindDamage(_loc1_,true);
         player.takeDarknessDamage(_loc1_,true);
         player.takeAcidDamage(_loc1_,true);
         player.takePoisonDamage(_loc1_,true);
         player.takeMagicDamage(_loc1_,true);
         ZenniCombatEffects.attemptPlayer(2,55);
         ZenniCombatEffects.attemptPlayer(4,45);
         if(this.perfect && flags[kFLAGS.ZENNI_DRAGON_SPECIAL] > 0)
         {
            outputText("A white-gold streak burns through the center of the storm, bright enough to wash the other colors away. ");
            player.takeFireDamage(Math.round(_loc1_ * 1.5),true);
         }
      }
      
      private function eyeRay(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:Number = param2 ? 0.5 : 1;
         switch(param1)
         {
            case 0:
               outputText("Her gold eye catches the instant you shift your weight. Zenni moves before your next step is complete. ");
               if(!player.statStore.hasBuff("ZenniPredatorSight"))
               {
                  player.buff("ZenniPredatorSight").withText("Predator\'s Sight").addSpe(this.perfect ? (param2 ? -6 : -15) : -4).combatTemporary(2);
               }
               break;
            case 1:
               outputText("Her green eye fixes on the opening beneath your guard. A claw follows a heartbeat later. ");
               if(!player.statStore.hasBuff("ZenniAnalysis"))
               {
                  player.buff("ZenniAnalysis").withText("Anatomical Analysis").addTou(this.perfect ? (param2 ? -8 : -20) : -5).combatTemporary(2);
               }
               player.takePhysDamage(Math.round(str * 0.25 * _loc3_),true);
               break;
            case 2:
               outputText(this.perfect ? "Violet light flickers in one eye. Zenni draws in her ribs, and the overlapping plates tighten where you last struck. " : "Her violet eye narrows. Zenni shifts her stance under the white coat, testing how you react. ");
               if(!statStore.hasBuff("ZenniMysticSight"))
               {
                  this.buff("ZenniMysticSight").withText("Mystic Sight").addWis(this.perfect ? (param2 ? 12 : 35) : 7).combatTemporary(2);
               }
               break;
            case 3:
               outputText(this.perfect ? "Her red eye flashes toward a gap in your guard. A narrow ray snaps out along the line of her pointed finger. " : "Her red eye catches an exposed joint; one of her lower hands strikes for it. ");
               if(this.perfect)
               {
                  player.takeMagicDamage(Math.round(inte * 0.3 * _loc3_),true);
               }
               else
               {
                  player.takePhysDamage(Math.round(str * 0.12 * _loc3_),true);
               }
               break;
            case 4:
               outputText("Her blue eye meets yours. The floor seems to tilt for an instant, and you have to fight to keep your balance. ");
               if(this.perfect && !player.statStore.hasBuff("ZenniDominionMind"))
               {
                  player.buff("ZenniDominionMind").withText("Dominion Gaze").addInt(param2 ? -5 : -12).combatTemporary(2);
               }
               else if(!this.perfect && !player.statStore.hasBuff("ZenniEarlyAnalysis"))
               {
                  player.buff("ZenniEarlyAnalysis").withText("Sixfold Analysis").addSpe(-4).combatTemporary(2);
               }
               break;
            default:
               outputText("The pink eye turns toward where you are about to move. Zenni adjusts before you get there. ");
               if(!statStore.hasBuff("ZenniPrediction"))
               {
                  this.buff("ZenniPrediction").withText("Combat Prediction").addSpe(this.perfect ? (param2 ? 14 : 40) : 8).combatTemporary(2);
               }
         }
      }
      
      private function sixfoldPetrifyingOmnicast() : void
      {
         var _loc2_:String = null;
         outputText(this.perfect ? "All six eyes widen at once. Their lights cross in front of her face, searching for different openings. The air begins to glitter around your limbs. " : "Zenni studies your footing with all six eyes. She watches your breath, shoulders, and hands, then shifts to meet the movement you have not made yet. ");
         var _loc1_:int = 0;
         while(_loc1_ < 6)
         {
            this.eyeRay(_loc1_,true);
            _loc1_++;
         }
         if(this.perfect)
         {
            outputText("The crossing rays tighten around your limbs as a stony chill creeps across your skin. ");
            _loc2_ = ZenniCombatEffects.attemptPlayer(10,25);
            outputText(_loc2_ == "applied" ? "Your muscles seize as the mineralizing pressure takes hold. " : "You force your limbs to move before the stiffness can settle. ");
            ZenniCombatEffects.attemptPlayer(5,40);
         }
         else
         {
            outputText("Her eyes track your next step before you take it; she moves into position to meet you. ");
         }
      }
      
      private function fourfoldWingPounce() : void
      {
         outputText("Zenni springs forward. Four claws strike in quick, uneven beats, forcing your guard high and low. Her wings hammer once, adding their weight to the last blow. ");
         this.combinedVenom(str * 0.7 + weaponAttack);
         ZenniCombatEffects.attemptPlayer(1,this.perfect ? 60 : 35);
         player.takeWindDamage(Math.round(wis * 0.18),true);
         player.takeFireDamage(Math.round(inte * 0.18),true);
      }
      
      private function manticoreTailSweep() : void
      {
         outputText(this.perfect ? "The heavy tail sweeps your legs. Before you can recover, its huge hooked stinger snaps toward the opening. One blazing wing rises to shield Zenni as she strikes. " : "Her lower claws knock your guard aside. The upper pair follows through with a sharp, venomous strike. ");
         this.combinedVenom(str * 0.65 + weaponAttack);
         ZenniCombatEffects.attemptPlayer(3,this.perfect ? 65 : 35);
         player.addCombatBuff("spe",-10,this.perfect ? "Stinger Sweep" : "Claw Sweep","ZenniSweep");
      }
      
      private function resonantCataclysm() : void
      {
         outputText(this.perfect ? "Zenni lets a high note ring through the chamber, then drives a rough roar beneath it. The sounds collide. The air shakes, and keeping your thoughts together becomes difficult. " : "A harsh vibration rises in Zenni\'s throat. She beats her wings to carry it forward, rattling everything nearby. ");
         if(this.perfect)
         {
            player.takeMagicDamage(Math.round(wis * 0.5),true);
            player.takePsychicDamage(Math.round(wis * 0.25),true);
            ZenniCombatEffects.attemptPlayer(6,40);
            ZenniCombatEffects.attemptPlayer(7,35);
         }
         else
         {
            player.takePhysDamage(Math.round(wis * 0.3),true);
         }
         player.takeWindDamage(Math.round(wis * 0.36),true);
         if(!player.statStore.hasBuff("ZenniResonanceMind"))
         {
            player.buff("ZenniResonanceMind").withText(this.perfect ? "Resonant Cataclysm" : "Engineered Resonance").addInt(this.perfect ? -12 : -5).combatTemporary(2);
         }
         if(!player.statStore.hasBuff("ZenniResonanceMove"))
         {
            player.buff("ZenniResonanceMove").withText(this.perfect ? "Resonant Cataclysm" : "Engineered Resonance").addSpe(this.perfect ? -10 : -5).combatTemporary(2);
         }
      }
      
      private function totalAdaptation() : void
      {
         this.lastRenewal = this.round;
         outputText(this.perfect ? "Zenni braces all four palms against the stone. Torn scales draw together while the plates beneath them shift, covering the place you hurt her. " : "Zenni braces on all four hands. Beneath her coat, wounded tissue pulls together as she steadies her breathing. ");
         HP = Math.min(maxHP(),HP + Math.round(maxHP() * (this.perfect ? 0.15 : 0.1)));
         if(!statStore.hasBuff("ZenniAdaptation"))
         {
            this.buff("ZenniAdaptation").withText(this.perfect ? "Total Adaptation" : "Emergency Reconstruction").addTou(this.perfect ? 55 : 20).combatTemporary(2);
         }
         if(this.perfect && !statStore.hasBuff("ZenniAdaptationMagic"))
         {
            this.buff("ZenniAdaptationMagic").withText("Total Adaptation").addWis(35).combatTemporary(2);
         }
      }
      
      private function unstableSynthesis() : void
      {
         var _loc4_:int = 0;
         this.lastSynthesis = this.round;
         var _loc1_:int = rand(ZenniScaling.PROTOTYPE_RECIPES.length);
         var _loc2_:Array = ZenniScaling.PROTOTYPE_RECIPES[_loc1_];
         outputText("Zenni cracks two ampoules over a brass mixer. \"Those proportions should work.\" She looks at the fizzing contents. \"Should.\" ");
         var _loc3_:Boolean = rand(100) < 15;
         if(_loc3_)
         {
            outputText("The mixture sputters against the floor and goes out. Zenni stares at the stain. \"Oh. That was not what I expected.\" ");
            player.takeAcidDamage(Math.round(inte * 0.08),true);
            return;
         }
         player.takePhysDamage(Math.round(str * 0.2),true);
         player.takeAcidDamage(Math.round(inte * 0.18),true);
         for each(_loc4_ in _loc2_)
         {
            ZenniCombatEffects.attemptPlayer(_loc4_,45);
         }
      }
      
      private function controlledSynthesis() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         this.lastSynthesis = this.round;
         if(player.hasStatusEffect(StatusEffects.IzmaBleed))
         {
            _loc1_ = ZenniScaling.SYNTHESIS_BLEED;
         }
         else if(player.hasStatusEffect(StatusEffects.BurnDoT))
         {
            _loc1_ = ZenniScaling.SYNTHESIS_BURN;
         }
         else if(player.hasStatusEffect(StatusEffects.Blind))
         {
            _loc1_ = ZenniScaling.SYNTHESIS_BLIND;
         }
         else
         {
            _loc1_ = ZenniScaling.SYNTHESIS_DEFAULT;
         }
         outputText("Zenni catches three reagents between her lower fingers. \"All right. These ones agree with each other.\" A sharp chemical spray cuts through a rising pulse of sound. ");
         player.takeAcidDamage(Math.round(inte * 0.22),true);
         player.takePsychicDamage(Math.round(wis * 0.16),true);
         for each(_loc2_ in _loc1_)
         {
            ZenniCombatEffects.attemptPlayer(_loc2_,68);
         }
      }
      
      private function pandorasGenesis() : void
      {
         if(!this.perfect)
         {
            this.sixfoldPetrifyingOmnicast();
            return;
         }
         outputText("Zenni opens her wings until their light fills the room. Six eyes flare. Four hands align her prepared reagents while the huge stinger rises over her shoulder. A single clear note cuts through the heat. \"Pandora\'s Genesis. Let us see what you can survive.\"\n\n");
         ZenniCombatEffects.pandoraPlayer();
      }
      
      public function tryPhoenixRebirth() : Boolean
      {
         if(this.rebirthUsed || HP > minHP() || !(this.recruitmentTrial || SceneLib.zenniScene.isLethalFight()))
         {
            return false;
         }
         this.rebirthUsed = true;
         HP = Math.max(1,Math.round(maxHP() * (this.perfect ? 0.6 : 0.3)));
         outputText("Zenni falls. For a breath the room is still. Then crimson fire races across her wings and beneath her skin. Her wounds close as she struggles upright. \"There!\" She draws a ragged breath. \"That part worked.\" Fire rolls out from her in a widening ring.\n\n");
         player.takeFireDamage(Math.round(inte * (this.perfect ? 0.3 : 0.18)),true);
         if(this.perfect)
         {
            player.takeWindDamage(Math.round(wis * 0.12),true);
         }
         if(hasStatusEffect(StatusEffects.Stunned))
         {
            removeStatusEffect(StatusEffects.Stunned);
         }
         return true;
      }
      
      override protected function performCombatAction() : void
      {
         ++this.round;
         var _loc1_:int = int(flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE]);
         if(_loc1_ > 0)
         {
            flags[kFLAGS.ZENNI_DEBUG_FORCED_MOVE] = 0;
         }
         if(this.perfect && this.round == 1 && _loc1_ == 0)
         {
            this.pandorasGenesis();
            return;
         }
         var _loc2_:int = _loc1_ > 0 ? int(_loc1_ - 1) : this.selectTactic();
         if(_loc1_ >= 7 && _loc1_ <= 12)
         {
            this.eyeRay(_loc1_ - 7);
            return;
         }
         if(_loc1_ == 13)
         {
            _loc2_ = 6;
         }
         if(_loc1_ == 14)
         {
            _loc2_ = 13;
         }
         this.lastMove = _loc2_;
         var _loc3_:Number = player.HP;
         switch(_loc2_)
         {
            case 0:
               this.fourfoldWingPounce();
               break;
            case 1:
               this.manticoreTailSweep();
               break;
            case 2:
               this.lastSignature = this.round;
               this.chromaticBreathstorm();
               break;
            case 3:
               this.resonantCataclysm();
               break;
            case 4:
               this.lastEyes = this.round;
               this.sixfoldPetrifyingOmnicast();
               break;
            case 5:
               this.totalAdaptation();
               break;
            case 6:
               if(this.perfect)
               {
                  this.controlledSynthesis();
               }
               else
               {
                  this.unstableSynthesis();
               }
               break;
            case 13:
               this.pandorasGenesis();
               break;
            default:
               this.fourfoldWingPounce();
         }
         if(_loc1_ == 0)
         {
            this.recordTactic(_loc2_,_loc3_);
         }
      }
      
      override public function takePhysDamage(param1:Number, param2:Boolean = false, param3:Number = 1, param4:Boolean = false) : Number
      {
         return super.takePhysDamage(Math.round(param1 * 0.9),param2,param3,param4);
      }
      
      override public function takeMagicDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeMagicDamage(Math.round(param1 * (this.perfect ? 0.8 : 0.95)),param2);
      }
      
      override public function takeFireDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeFireDamage(Math.round(param1 * 0.5),param2);
      }
      
      override public function takeIceDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeIceDamage(Math.round(param1 * (this.perfect ? 0.5 : 0.85)),param2);
      }
      
      override public function takeLightningDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeLightningDamage(Math.round(param1 * (this.perfect ? 0.5 : 0.85)),param2);
      }
      
      override public function takeAcidDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeAcidDamage(Math.round(param1 * 0.4),param2);
      }
      
      override public function takeWaterDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeWaterDamage(Math.round(param1 * (this.perfect ? 0.6 : 0.9)),param2);
      }
      
      override public function takeEarthDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeEarthDamage(Math.round(param1 * (this.perfect ? 0.6 : 0.9)),param2);
      }
      
      override public function takeWindDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeWindDamage(Math.round(param1 * 0.6),param2);
      }
      
      override public function takePoisonDamage(param1:Number, param2:Boolean = false) : Number
      {
         return 0;
      }
      
      override public function defeated(param1:Boolean) : void
      {
         SceneLib.zenniScene.afterVictory(param1);
      }
      
      override public function won(param1:Boolean, param2:Boolean) : void
      {
         SceneLib.zenniScene.afterDefeat();
      }
      
      override public function prepareForCombat() : void
      {
         super.prepareForCombat();
         if(newGamePlusMod() > 0)
         {
            return;
         }
         var _loc1_:Number = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         var _loc4_:Number = 0;
         var _loc5_:Number = 0;
         var _loc6_:Number = 0;
         var _loc7_:Number = 0;
         if(hasPerk(PerkLib.ChimericalBodyInitialStage))
         {
            _loc2_ += 0.05 * tou;
            _loc6_ += 0.05 * lib;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiBasicStage))
         {
            _loc1_ += 0.05 * str;
            _loc3_ += 0.05 * spe;
            _loc4_ += 0.05 * inte;
         }
         if(hasPerk(PerkLib.ChimericalBodyBasicStage))
         {
            _loc1_ += 0.05 * str;
            _loc2_ += 0.05 * tou;
            _loc3_ += 0.05 * spe;
            _loc4_ += 0.05 * inte;
            _loc5_ += 0.1 * wis;
            _loc7_ += 5;
         }
         if(hasPerk(PerkLib.ChimericalBodyImprovedStage))
         {
            _loc1_ += 0.05 * str;
            _loc2_ += 0.05 * tou;
            _loc3_ += 0.05 * spe;
            _loc4_ += 0.05 * inte;
            _loc5_ += 0.05 * wis;
            _loc6_ += 0.1 * lib;
            _loc7_ += 5;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiAdvancedStage))
         {
            _loc1_ += 0.1 * str;
            _loc2_ += 0.1 * tou;
            _loc3_ += 0.05 * spe;
            _loc4_ += 0.05 * inte;
            _loc5_ += 0.05 * wis;
            _loc6_ += 0.05 * lib;
            _loc7_ += 5;
         }
         if(hasPerk(PerkLib.ChimericalBodyAdvancedStage))
         {
            _loc1_ += 0.1 * str;
            _loc2_ += 0.1 * tou;
            _loc3_ += 0.15 * spe;
            _loc4_ += 0.05 * inte;
            _loc5_ += 0.1 * wis;
            _loc7_ += 5;
         }
         if(hasPerk(PerkLib.ChimericalBodySuperiorStage))
         {
            _loc1_ += 0.1 * str;
            _loc2_ += 0.1 * tou;
            _loc3_ += 0.1 * spe;
            _loc4_ += 0.1 * inte;
            _loc5_ += 0.1 * wis;
            _loc6_ += 0.05 * lib;
            _loc7_ += 5;
         }
         if(hasPerk(PerkLib.ChimericalBodySemiPeerlessStage))
         {
            _loc1_ += 0.15 * str;
            _loc2_ += 0.15 * tou;
            _loc3_ += 0.15 * spe;
            _loc4_ += 0.05 * inte;
            _loc5_ += 0.05 * wis;
            _loc6_ += 0.1 * lib;
            _loc7_ += 10;
         }
         if(hasPerk(PerkLib.ChimericalBodyPeerlessStage))
         {
            _loc1_ += 0.15 * str;
            _loc2_ += 0.15 * tou;
            _loc3_ += 0.15 * spe;
            _loc4_ += 0.1 * inte;
            _loc5_ += 0.1 * wis;
            _loc6_ += 0.05 * lib;
            _loc7_ += 10;
         }
         if(hasPerk(PerkLib.ChimericalBodyEpicStage))
         {
            _loc1_ += 0.1 * str;
            _loc2_ += 0.1 * tou;
            _loc3_ += 0.1 * spe;
            _loc4_ += 0.2 * inte;
            _loc5_ += 0.2 * wis;
            _loc6_ += 0.15 * lib;
            _loc7_ += 15;
         }
         var _loc8_:Number = 0;
         var _loc9_:Number = Math.round(_loc1_);
         this.strStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc2_);
         this.touStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc3_);
         this.speStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc4_);
         this.intStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc5_);
         this.wisStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc6_);
         this.libStat.core.value += _loc9_;
         _loc8_ += _loc9_;
         _loc9_ = Math.round(_loc7_);
         statStore.addBuff("sens",_loc9_,"ZenniChimeraAscension",{});
         _loc8_ += _loc9_;
         if(level > 10)
         {
            _loc8_ *= int((level / 10 + 1) * 3);
         }
         bonusAscMaxHP += _loc8_;
      }
      
      override protected function maxHP_base() : Number
      {
         var _loc1_:Number = super.maxHP_base();
         return newGamePlusMod() == 0 ? _loc1_ + bonusAscMaxHP : _loc1_;
      }
   }
}

