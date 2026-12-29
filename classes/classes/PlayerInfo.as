package classes
{
   import classes.BodyParts.Tail;
   import classes.GlobalFlags.*;
   import classes.IMutations.IMutationsLib;
   import classes.Scenes.Camp.CampStatsAndResources;
   import classes.Scenes.Combat.AbstractGeneral;
   import classes.Scenes.Combat.AbstractSoulSkill;
   import classes.Scenes.Combat.AbstractSpecial;
   import classes.Scenes.Combat.AbstractSpell;
   import classes.Scenes.Combat.CombatAbility;
   import classes.Scenes.Crafting;
   import classes.Scenes.NPCs.ArianScene;
   import classes.Scenes.NPCs.BelisaFollower;
   import classes.Scenes.NPCs.CharybdisFollower;
   import classes.Scenes.NPCs.DriderTown;
   import classes.Scenes.NPCs.ElectraFollower;
   import classes.Scenes.NPCs.EtnaDaughterScene;
   import classes.Scenes.NPCs.EvangelineFollower;
   import classes.Scenes.NPCs.Forgefather;
   import classes.Scenes.NPCs.IsabellaScene;
   import classes.Scenes.NPCs.LilyFollower;
   import classes.Scenes.NPCs.LunaFollower;
   import classes.Scenes.NPCs.NadiaFollower;
   import classes.Scenes.NPCs.TyrantiaFollower;
   import classes.Scenes.NPCs.ZenjiScenes;
   import classes.Scenes.Places.HeXinDao.JourneyToTheEast;
   import classes.Scenes.Places.Mindbreaker;
   import classes.Scenes.Places.RuinedTownRebuilt;
   import classes.Scenes.SceneLib;
   import classes.Stats.PrimaryStat;
   import classes.Stats.StatUtils;
   import classes.StatusEffects.VampireThirstEffect;
   import coc.view.MainView;
   
   public class PlayerInfo extends BaseContent
   {
      
      private static var filterChoices:Array = [0,1,1,1,1,1,1,1,1,1];
      
      private var perkList:Array = [];
      
      public function PlayerInfo()
      {
         super();
      }
      
      private function statsMenu(param1:int) : void
      {
         menu();
         addButton(0,"Next",playerMenu);
         if(player.hasknownAbilities())
         {
            addButton(4,"Abilities",this.displayStatsAbilities);
         }
         addButton(5,"General",this.displayStats);
         addButton(6,"Combat",this.displayStatsCombat);
         addButton(7,"NPC\'s",this.displayStatsNpcs);
         addButton(8,"Children",this.displayStatsChildren);
         addButton(9,"Mastery",this.displayStatsmastery);
         if(param1 >= 4 && param1 <= 9)
         {
            button(param1).disable("You are currently on this stats page.");
         }
         if(param1 == 4 || param1 >= 10 && param1 <= 14)
         {
            button(4).disable("You are currently on this stats page.");
            if(param1 == 4)
            {
               param1 = 10;
            }
            addButton(10,"All",this.displayStatsAbilities);
            addButtonIfTrue(11,"General",curry(this.displayStatsAbilities,AbstractGeneral,11),"You currently have no general abilities",player.hasknownAbilitiesOfClass(AbstractGeneral));
            addButtonIfTrue(12,"Spells",curry(this.displayStatsAbilities,AbstractSpell,12),"You currently have no spells",player.hasknownAbilitiesOfClass(AbstractSpell));
            addButtonIfTrue(13,"SoulSkills",curry(this.displayStatsAbilities,AbstractSoulSkill,13),"You currently have no soulskills",player.hasknownAbilitiesOfClass(AbstractSoulSkill));
            addButtonIfTrue(14,"Specials",curry(this.displayStatsAbilities,AbstractSpecial,14),"You currently have no specials",player.hasknownAbilitiesOfClass(AbstractSpecial));
            if(param1 != 4)
            {
               button(param1).disable("You are currently viewing this category.");
            }
         }
      }
      
      public function displayStats() : void
      {
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         spriteSelect(null);
         clearOutput();
         displayHeader("General Stats");
         var _loc1_:String = "";
         if(flags[kFLAGS.HUNGER_ENABLED] > 0)
         {
            _loc1_ += "<b>Satiety:</b> " + Math.floor(player.hunger) + " / " + player.maxHunger() + " (";
            if(player.hunger <= 0)
            {
               _loc1_ += "[font-critical]Dying[/font]";
            }
            if(player.hunger > 0 && player.hunger < 10)
            {
               _loc1_ += "[font-red]Starving[/font]";
            }
            if(player.hunger >= 10 && player.hunger < 25)
            {
               _loc1_ += "[font-dred]Very hungry[/font]";
            }
            if(player.hunger >= 25 && player.hunger < 50)
            {
               _loc1_ += "Hungry";
            }
            if(player.hunger >= 50 && player.hunger < 75)
            {
               _loc1_ += "Not hungry";
            }
            if(player.hunger >= 75 && player.hunger < 90)
            {
               _loc1_ += "[font-olive]Satiated[/font]";
            }
            if(player.hunger >= 90 && player.hunger < 100)
            {
               _loc1_ += "[font-green]Full[/font]";
            }
            if(player.hunger >= 100)
            {
               _loc1_ += "[font-blue]Very full[/font]";
            }
            _loc1_ += ")\n";
         }
         if(player.hasStatusEffect(StatusEffects.SoulCohesion))
         {
            _loc1_ += "<b>Soul Cohesion:</b> " + (100 - player.statusEffectv1(StatusEffects.SoulCohesion)) + "%\n";
            _loc1_ += "<i>Absolute Soul Cohesion:</i> " + (100 - player.statusEffectv1(StatusEffects.SoulCohesion) + player.statusEffectv2(StatusEffects.SoulCohesion)) + "%\n";
         }
         else if(player.hasPerk(PerkLib.Soulless))
         {
            _loc1_ += "<b>Soul Cohesion:</b> 0%\n";
         }
         else
         {
            _loc1_ += "<b>Soul Cohesion:</b> 100%\n";
         }
         _loc1_ += "<b>Demonification Corruption Threshold:</b> below " + (101 - player.demonificationCorruptionThreshold()) + "% Soul Cohesion\n";
         if(player.hasPerk(PerkLib.ExanimationII))
         {
            _loc1_ += "<b>Soul Points:</b> ";
            if(player.perkv1(PerkLib.ExanimationIII) == 2)
            {
               _loc1_ += "" + player.perkv1(PerkLib.ExanimationII) + " / 264";
            }
            else if(player.perkv1(PerkLib.ExanimationIII) == 1)
            {
               _loc1_ += "" + player.perkv1(PerkLib.ExanimationII) + " / 212";
            }
            else
            {
               _loc1_ += "" + player.perkv1(PerkLib.ExanimationII) + " / 60";
            }
            _loc1_ += " (" + player.perkv2(PerkLib.ExanimationII) + ")\n";
         }
         _loc1_ += "<b>Times Transformed:</b> " + flags[kFLAGS.TIMES_TRANSFORMED] + "\n";
         _loc1_ += "<b>Tone:</b> " + player.tone + " / " + player.maxToneCap() + "\n";
         _loc1_ += "<b>Thickness:</b> " + player.thickness + " / " + player.maxThicknessCap() + "\n";
         _loc1_ += "<b>Feminity:</b> " + player.femininity + " / 100\n";
         _loc1_ += "<b>Hips:</b> " + player.hips.type + " / 20\n";
         _loc1_ += "<b>Butt:</b> " + player.butt.type + " / 20\n";
         _loc1_ += "<b>Anal Capacity:</b> " + Math.round(player.analCapacity()) + "\n";
         _loc1_ += "<b>Anal Looseness:</b> " + Math.round(player.ass.analLooseness) + "\n";
         _loc1_ += "<b>Fertility (Base) Rating:</b> " + Math.round(player.fertility) + "\n";
         _loc1_ += "<b>Fertility (With Bonuses) Rating:</b> " + Math.round(player.totalFertility()) + "\n";
         if(player.cumQ() > 0)
         {
            _loc1_ += "<b>Virility Rating:</b> " + Math.round(player.virilityQ() * 100) + "\n";
         }
         if(flags[kFLAGS.HUNGER_ENABLED] >= 1)
         {
            _loc1_ += "<b>Cum Production:</b> " + formatNumber(Math.round(player.cumQ())) + " / " + formatNumber(Math.round(player.cumCapacity())) + "mL (" + Math.round(player.cumQ() / player.cumCapacity() * 100) + "%) \n";
         }
         else
         {
            _loc1_ += "<b>Cum Production:</b> " + formatNumber(Math.round(player.cumQ())) + "mL\n";
         }
         if(player.lactationQ() > 0)
         {
            _loc1_ += "<b>Milk Production:</b> " + formatNumber(Math.round(player.lactationQ())) + "mL\n";
         }
         if(player.hasStatusEffect(StatusEffects.Feeder))
         {
            _loc1_ += "<b>Hours Since Last Time Breastfed Someone:</b>  " + player.statusEffectv2(StatusEffects.Feeder);
            if(player.statusEffectv2(StatusEffects.Feeder) >= 72)
            {
               _loc1_ += " (Too long! Sensitivity increasing!)";
            }
            _loc1_ += "\n";
         }
         _loc1_ += "<b>Pregnancy Speed Multiplier:</b> ";
         var _loc2_:Number = 1;
         if(player.hasPerk(PerkLib.Diapause))
         {
            _loc1_ += "? (Variable due to Diapause)\n";
         }
         else
         {
            if(player.hasPerk(PerkLib.MaraesGiftFertility))
            {
               _loc2_++;
            }
            if(player.hasPerk(PerkLib.BroodMother))
            {
               _loc2_++;
            }
            if(player.hasPerk(PerkLib.FerasBoonBreedingBitch))
            {
               _loc2_++;
            }
            if(player.hasPerk(PerkLib.MagicalFertility))
            {
               _loc2_++;
            }
            if(player.hasPerk(PerkLib.FerasBoonWideOpen) || player.hasPerk(PerkLib.FerasBoonMilkingTwat))
            {
               _loc2_++;
            }
            _loc1_ += _loc2_ + "\n";
         }
         if(player.cocks.length > 0)
         {
            _loc1_ += "<b>Total Cocks:</b> " + player.cocks.length + "\n";
            _loc8_ = 0;
            _loc9_ = 0;
            _loc10_ = 0;
            while(_loc10_ < player.cocks.length)
            {
               _loc8_ += player.cocks[_loc10_].cockLength;
               _loc9_ += player.cocks[_loc10_].cockThickness;
               _loc10_++;
            }
            _loc1_ += "<b>Total Cock Length:</b> " + Math.round(_loc8_) + " inches\n";
            _loc1_ += "<b>Total Cock Girth:</b> " + Math.round(_loc9_) + " inches\n";
            _loc1_ += "<b>Hours since last cum:</b> " + player.hoursSinceCum + "\n";
         }
         if(player.vaginas.length > 0)
         {
            _loc1_ += "<b>Vaginal Capacity:</b> " + Math.round(player.vaginalCapacity()) + "\n" + "<b>Vaginal Looseness:</b> " + Math.round(player.looseness()) + "\n";
         }
         if(player.hasPerk(PerkLib.SpiderOvipositor) || player.hasPerk(PerkLib.BeeOvipositor) || player.hasPerk(PerkLib.AntOvipositor) || player.hasPerk(PerkLib.MantisOvipositor) || player.hasPerk(PerkLib.MothOvipositor) || player.hasPerk(PerkLib.EggCarrier))
         {
            _loc1_ += "<b>Ovipositor" + (player.hasPerk(PerkLib.EggCarrier) ? "/Frog" : "") + " Total Egg Count: " + player.eggs() + "\nOvipositor" + (player.hasPerk(PerkLib.EggCarrier) ? "/Frog" : "") + " Fertilized Egg Count: " + player.fertilizedEggs() + "</b>\n";
         }
         if(player.hasStatusEffect(StatusEffects.SlimeCraving))
         {
            _loc11_ = 1;
            if(player.hasPerk(PerkLib.Metabolization))
            {
               _loc11_ += 1;
            }
            if(player.hasPerk(PerkLib.ImprovedMetabolization))
            {
               _loc11_ += 1;
            }
            if(player.hasPerk(PerkLib.GreaterMetabolization))
            {
               _loc11_ += 1;
            }
            if(player.statusEffectv1(StatusEffects.SlimeCraving) >= 18)
            {
               _loc1_ += "<b>Slime Craving:</b> Active! You are currently losing strength and speed.  You should find fluids.\n";
            }
            else if(player.isSlime())
            {
               _loc1_ += "<b>Slime Stored:</b> " + (17 - player.statusEffectv1(StatusEffects.SlimeCraving)) * _loc11_ * 2 + " hours until you start losing strength.\n";
            }
            else
            {
               _loc1_ += "<b>Slime Stored:</b> " + (17 - player.statusEffectv1(StatusEffects.SlimeCraving)) * _loc11_ + " hours until you start losing strength.\n";
            }
         }
         if(_loc1_ != "")
         {
            outputText("\n<b><u>Body Stats</u></b>\n" + _loc1_);
         }
         var _loc3_:String = "";
         if(camp.getCampPopulation() > 0)
         {
            _loc3_ += "<b>Camp Population:</b> " + camp.getCampPopulation() + "\n";
            _loc3_ += "<i>Camp Aboveground Population:</i> " + (camp.getCampPopulation() - camp.getCampUndergroundPopulation()) + "\n";
            _loc3_ += "<i>Camp Underground Population:</i> " + camp.getCampUndergroundPopulation() + "\n";
            if(flags[kFLAGS.ANT_WAIFU] > 0)
            {
               _loc3_ += "<b>Ant Colony population:</b> " + (1 + flags[kFLAGS.ANT_KIDS] + flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT]) + "\n";
               _loc3_ += "<i>Queen: 1</i>\n";
               if(flags[kFLAGS.ANT_KIDS] > 0)
               {
                  _loc3_ += "<i>Ant Children: " + flags[kFLAGS.ANT_KIDS] + " (Current) / " + 250 * (1 + flags[kFLAGS.ANTHILL_EXPANSION]) + " (Sustain limit)</i>\n";
               }
               if(flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT] > 0)
               {
                  _loc3_ += "<i>Drider Children: " + flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT] + " (Current) / " + 50 * (1 + flags[kFLAGS.ANTHILL_EXPANSION]) + " (Sustain limit)</i>\n";
               }
            }
            _loc3_ += "<b>Minions Count:</b> " + player.playerMinionsCount() + "\n";
            if(player.hasStatusEffect(StatusEffects.SummonedElementals))
            {
               if(player.statusEffectv1(StatusEffects.SummonedElementals) > 0)
               {
                  _loc3_ += "<i>Normal Elementals:</i> " + player.statusEffectv1(StatusEffects.SummonedElementals) + "\n";
               }
               if(player.statusEffectv2(StatusEffects.SummonedElementals) > 0)
               {
                  _loc3_ += "<i>Epic Elementals:</i> " + player.statusEffectv2(StatusEffects.SummonedElementals) + "\n";
               }
               if(player.statusEffectv3(StatusEffects.SummonedElementals) > 0)
               {
                  _loc3_ += "<i>Unique Elementals:</i> " + player.statusEffectv3(StatusEffects.SummonedElementals) + "\n";
               }
            }
            if(flags[kFLAGS.PERMANENT_GOLEMS_BAG] > 0)
            {
               _loc3_ += "<i>Pernament Stone Golems:</i> " + flags[kFLAGS.PERMANENT_GOLEMS_BAG] + " / " + SceneLib.campMakeWinions.maxPermanentStoneGolemsBagSize() + "\n";
            }
            if(flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] > 0)
            {
               _loc3_ += "<i>Improved Pernament Stone Golems:</i> " + flags[kFLAGS.IMPROVED_PERMANENT_GOLEMS_BAG] + " / " + SceneLib.campMakeWinions.maxPermanentImprovedStoneGolemsBagSize() + "\n";
            }
            if(flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] > 0)
            {
               _loc3_ += "<i>Pernament Steel Golems:</i> " + flags[kFLAGS.PERMANENT_STEEL_GOLEMS_BAG] + " / " + SceneLib.campMakeWinions.maxPermanentSteelGolemsBagSize() + "\n";
            }
            if(flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] > 0)
            {
               _loc3_ += "<i>Improved Pernament Steel Golems:</i> " + flags[kFLAGS.IMPROVED_PERMANENT_STEEL_GOLEMS_BAG] + " / " + SceneLib.campMakeWinions.maxPermanentImprovedSteelGolemsBagSize() + "\n";
            }
            if(player.hasPerk(PerkLib.JobHaruspex))
            {
               if(player.perkv2(PerkLib.JobHaruspex) > 0)
               {
                  _loc3_ += "<i>Skeletal warriors:</i> " + player.perkv2(PerkLib.JobHaruspex) + " / " + SceneLib.campMakeWinions.maxSkeletonWarriors() + "\n";
               }
               if(player.perkv1(PerkLib.BoneyBow) > 0)
               {
                  _loc3_ += "<i>Skeletal archers:</i> " + player.perkv1(PerkLib.BoneyBow) + " / " + SceneLib.campMakeWinions.maxSkeletonArchers() + "\n";
               }
               if(player.perkv1(PerkLib.BoneyWand) > 0)
               {
                  _loc3_ += "<i>Skeletal mages:</i> " + player.perkv1(PerkLib.BoneyWand) + " / " + SceneLib.campMakeWinions.maxSkeletonMages() + "\n";
               }
               if(player.perkv1(PerkLib.BoneGiants) > 0)
               {
                  _loc3_ += "<i>Skeletal giants:</i> " + player.perkv1(PerkLib.BoneGiants) + " / " + SceneLib.campMakeWinions.maxSkeletonGiants() + "\n";
               }
               if(player.perkv1(PerkLib.BoneBallistaSkelies) > 0)
               {
                  _loc3_ += "<i>Bone Ballista Skeletons:</i> " + player.perkv1(PerkLib.BoneBallistaSkelies) + " / " + SceneLib.campMakeWinions.maxBoneBallistaSkeletons() + "\n";
               }
               if(player.perkv1(PerkLib.GigachadSkeletalMages) > 0)
               {
                  _loc3_ += "<i>Skeletal gigachad mages:</i> " + player.perkv1(PerkLib.GigachadSkeletalMages) + " / " + SceneLib.campMakeWinions.maxSkeletonGigachadMages() + "\n";
               }
            }
            if(player.hasPerk(PerkLib.MummyLord))
            {
               _loc3_ += "<b>Mummies:</b> " + player.perkv1(PerkLib.MummyLord) + " / " + player.mummyControlLimit() + "\n";
            }
            if(player.hasPerk(PerkLib.UndeadLord))
            {
               _loc3_ += "<b>Zombies:</b> " + player.perkv1(PerkLib.UndeadLord) + " / " + player.zombieControlLimit() + "\n";
            }
            if(player.hasPerk(PerkLib.FungalNobility))
            {
               _loc3_ += "<b>Matango:</b> " + player.perkv1(PerkLib.FungalNobility) + " / " + player.matangoControlLimit() + "\n";
            }
            if(player.hasPerk(PerkLib.JobTamer) && SceneLib.campMakeWinions.currentTamedMonstersIncludingGroupsCount() > 0)
            {
               _loc3_ += "<i>Tamed monsters:</i> " + SceneLib.campMakeWinions.currentTamedMonstersIncludingGroupsCount() + "\n";
            }
            if(player.isRace(Races.FMINDBREAKER) || player.isRace(Races.MMINDBREAKER))
            {
               _loc3_ += "<b>Mindbroken Minions:</b> " + Mindbreaker.MindBreakerConvert + "\n";
               _loc3_ += "<b>Mindbreaker Goal:</b> " + Mindbreaker.MindBreakerConvertGoal + "\n";
            }
            if(player.isAnyRaceCached(Races.WEREWOLF,Races.CERBERUS) && player.hasMutation(IMutationsLib.AlphaHowlIM))
            {
               _loc3_ += "<b>Female Werewolfs:</b> " + LunaFollower.WerewolfPackMember + "\n";
            }
            if(player.isRaceCached(Races.CERBERUS) && player.hasMutation(IMutationsLib.AlphaHowlIM) && player.hasMutation(IMutationsLib.HellhoundFireBallsIM) && player.perkv1(IMutationsLib.HellhoundFireBallsIM) >= 2)
            {
               _loc3_ += "<b>Hellhounds:</b> " + LunaFollower.HellhoundPackMember + "\n";
            }
         }
         if(flags[kFLAGS.CAMP_UPGRADES_FISHERY] >= 1)
         {
            _loc3_ += "<b>Fishery daily production:</b> " + camp.FisheryDailyProduction() + "\n";
            _loc3_ += "<b>Fishery workers (current/max):</b> " + camp.FisheryWorkersCount() + "/" + camp.FisheryMaxWorkersCount() + "\n";
         }
         if(RuinedTownRebuilt.RebuildState == 3)
         {
            _loc3_ += "<b>Mousetown Population:</b> " + RuinedTownRebuilt.MousetownPopulation + " (" + RuinedTownRebuilt.MouseTownPopCap + ")\n";
            _loc3_ += "<b>Mousetown Prosperity:</b> " + RuinedTownRebuilt.prosperityvar + "\n";
            _loc3_ += "<b>Mousetown Houses (current / cap):</b> " + RuinedTownRebuilt.HouseNumber + " / " + SceneLib.ruinedTown.housesUpperLimit() + "\n";
         }
         _loc3_ += "<b>Nails:</b> " + CampStatsAndResources.NailsResc + "/" + SceneLib.campUpgrades.checkMaterialsCapNails() + "\n";
         _loc3_ += "<b>Wood:</b> " + CampStatsAndResources.WoodResc + "/" + SceneLib.campUpgrades.checkMaterialsCapWood() + "\n";
         _loc3_ += "<b>Stone:</b> " + CampStatsAndResources.StonesResc + "/" + SceneLib.campUpgrades.checkMaterialsCapStones() + "\n";
         _loc3_ += "<b>Metal Pieces:</b> " + CampStatsAndResources.MetalPieces + "/200" + "\n";
         _loc3_ += "<b>Mechanisms:</b> " + CampStatsAndResources.MechanismResc + "/200" + "\n";
         _loc3_ += "<b>Energy Cores:</b> " + CampStatsAndResources.EnergyCoreResc + "/200" + "\n";
         _loc3_ += "<b>Granite:</b> " + Forgefather.granite + "/" + Forgefather.matCap + "\n";
         _loc3_ += "<b>Ebony:</b> " + Forgefather.ebony + "/" + Forgefather.matCap + "\n";
         _loc3_ += "<b>Alabaster:</b> " + Forgefather.alabaster + "/" + Forgefather.matCap + "\n";
         _loc3_ += "<b>Marble:</b> " + Forgefather.marble + "/" + Forgefather.matCap + "\n";
         _loc3_ += "<b>Sandstone:</b> " + Forgefather.sandstone + "/" + Forgefather.matCap + "\n";
         if(_loc3_ != "")
         {
            outputText("\n<b><u>Camp Stats</u></b>\n" + _loc3_);
         }
         var _loc4_:String = "";
         if(player.hasKeyItem("Radiant shard") >= 0)
         {
            _loc4_ += "<b>Radiant Shards:</b> " + player.keyItemvX("Radiant shard",1) + "\n";
         }
         if(player.hasStatusEffect(StatusEffects.BlessedItemAtTheLake))
         {
            _loc4_ += "<b>Collected Beautiful Items:</b> " + player.statusEffectv1(StatusEffects.BlessedItemAtTheLake) + "\n";
         }
         _loc4_ += "<b>Basic Jobs:</b> " + player.currentBasicJobs() + " / 13 (11 Jobs + All-Rounder Job and Soul Cultivator)\n";
         _loc4_ += "<b>Advanced Jobs:</b> " + player.currentAdvancedJobs() + " / " + player.maxAdvancedJobs() + "\n";
         _loc4_ += "<b>Hidden Jobs:</b> " + player.currentHiddenJobs() + " / " + player.maxHiddenJobs() + "\n";
         _loc4_ += "<b>Prestige Jobs:</b> " + player.currentPrestigeJobs() + " / " + player.maxPrestigeJobs() + "\n";
         if(player.hasStatusEffect(StatusEffects.AdventureGuildQuestsCounter1))
         {
            _loc4_ += "<b>Imp Hunt Quests completed:</b> " + player.statusEffectv1(StatusEffects.AdventureGuildQuestsCounter1) + "\n";
            _loc4_ += "<b>Demons Hunt Quests completed:</b> " + player.statusEffectv2(StatusEffects.AdventureGuildQuestsCounter1) + "\n";
            _loc4_ += "<b>Minotaur Hunt Quests completed:</b> " + player.statusEffectv3(StatusEffects.AdventureGuildQuestsCounter1) + "\n";
         }
         if(player.hasStatusEffect(StatusEffects.AdventureGuildQuestsCounter2))
         {
            _loc4_ += "<b>Feral Tentacle Beasts Hunt Quests completed:</b> " + player.statusEffectv1(StatusEffects.AdventureGuildQuestsCounter2) + "\n";
            _loc4_ += "<b>Feral Imp Hunt Quests completed:</b> " + player.statusEffectv2(StatusEffects.AdventureGuildQuestsCounter2) + "\n";
         }
         if(player.hasStatusEffect(StatusEffects.AdventureGuildQuestsCounter4))
         {
            _loc4_ += "<b>Black Chitin Gathering Quests completed:</b> " + player.statusEffectv1(StatusEffects.AdventureGuildQuestsCounter4) + "\n";
            _loc4_ += "<b>Green Gel Gathering Quests completed:</b> " + player.statusEffectv2(StatusEffects.AdventureGuildQuestsCounter4) + "\n";
         }
         if(flags[kFLAGS.CORRUPTED_GLADES_DESTROYED] > 0)
         {
            if(flags[kFLAGS.CORRUPTED_GLADES_DESTROYED] < 100)
            {
               _loc4_ += "<b>Corrupted Glades Status:</b> " + (100 - flags[kFLAGS.CORRUPTED_GLADES_DESTROYED]) + "% remaining\n";
            }
            else
            {
               _loc4_ += "<b>Corrupted Glades Status:</b> Extinct\n";
            }
         }
         if(JourneyToTheEast.AhriTavernTalks > 0)
         {
            _loc4_ += "<b>Conversion (5 stat points to 1 perk point) counter:</b> " + JourneyToTheEast.AhriStatsToPerksConvertCounter + " / 10\n";
         }
         if(JourneyToTheEast.EvelynnTavernTalks > 0)
         {
            _loc4_ += "<b>Conversion (1 perk point to 5 stat points) counter:</b> " + JourneyToTheEast.EvelynnPerksToStatsConvertCounter + " / 10\n";
         }
         if(flags[kFLAGS.EGGS_BOUGHT] > 0)
         {
            _loc4_ += "<b>Eggs Traded For:</b> " + flags[kFLAGS.EGGS_BOUGHT] + "\n";
         }
         if(flags[kFLAGS.TIMES_AUTOFELLATIO_DUE_TO_CAT_FLEXABILITY] > 0)
         {
            _loc4_ += "<b>Times Had Fun with Feline Flexibility:</b> " + flags[kFLAGS.TIMES_AUTOFELLATIO_DUE_TO_CAT_FLEXABILITY] + "\n";
         }
         if(flags[kFLAGS.FAP_ARENA_SESSIONS] > 0)
         {
            _loc4_ += "<b>Times Circle Jerked in the Arena:</b> " + flags[kFLAGS.FAP_ARENA_SESSIONS] + "\n<b>Victories in the Arena:</b> " + flags[kFLAGS.FAP_ARENA_VICTORIES] + "\n";
         }
         if(flags[kFLAGS.SPELLS_CAST] > 0)
         {
            _loc4_ += "<b>Spells Cast:</b> " + flags[kFLAGS.SPELLS_CAST] + "\n";
         }
         if(flags[kFLAGS.ARROWS_SHOT] > 0)
         {
            _loc4_ += "<b>Arrows Fired:</b> " + flags[kFLAGS.ARROWS_SHOT] + "\n";
         }
         if(flags[kFLAGS.TIMES_BAD_ENDED] > 0)
         {
            _loc4_ += "<b>Times Bad-Ended:</b> " + flags[kFLAGS.TIMES_BAD_ENDED] + "\n";
         }
         if(SceneLib.erlkingScene.playerHuntScore() > 0)
         {
            _loc4_ += "<b>Wild Hunt score:</b> " + SceneLib.erlkingScene.playerHuntScore() + "\n";
         }
         if(flags[kFLAGS.TIMES_ORGASMED] > 0)
         {
            _loc4_ += "<b>Times Orgasmed:</b> " + flags[kFLAGS.TIMES_ORGASMED] + "\n";
         }
         if(flags[kFLAGS.LUNA_MOON_CYCLE] > 0)
         {
            if(flags[kFLAGS.LUNA_MOON_CYCLE] == 8)
            {
               _loc4_ += "[font-red]<b>Day of the Moon Cycle:</b> " + flags[kFLAGS.LUNA_MOON_CYCLE] + " (FULL MOON)[/font]";
            }
            else if(flags[kFLAGS.LUNA_MOON_CYCLE] == 4)
            {
               _loc4_ += "<b>Day of the Moon Cycle:</b> " + flags[kFLAGS.LUNA_MOON_CYCLE] + " (New Moon)";
            }
            else
            {
               _loc4_ += "<b>Day of the Moon Cycle:</b> " + flags[kFLAGS.LUNA_MOON_CYCLE] + " (Half Moon)";
            }
            _loc4_ += "\n";
         }
         if(flags[kFLAGS.ARIAN_EGG_EVENT] > 0)
         {
            if(flags[kFLAGS.ARIAN_EGG_EVENT] == 30)
            {
               _loc4_ += "[font-red]<b>Arian Egg Event cycle:</b> " + flags[kFLAGS.ARIAN_EGG_EVENT] + " (choose egg type before the window of decision will be gone for another 30 days)[/font]\n";
            }
            else
            {
               _loc4_ += "<b>Arian Egg Event cycle:</b> " + flags[kFLAGS.ARIAN_EGG_EVENT] + "\n";
            }
         }
         _loc4_ += "<b>Ebon Labyrinth:</b> Explored up to " + flags[kFLAGS.EBON_LABYRINTH_RECORD] + " room\n";
         _loc4_ += "<b>Exp needed to lvl up:</b> ";
         if(player.level < CoC.instance.levelCap || player.negativeLevel > 0)
         {
            _loc4_ += "" + player.requiredXP() + "\n";
         }
         else
         {
            _loc4_ += "N/A (You are already at max lvl)\n";
         }
         _loc4_ += "<b>Ascension points (currently possessed):</b> " + player.ascensionPerkPoints + "\n";
         _loc4_ += "<b>Ascension points (possible to gain during next ascension):</b> " + camp.possibleToGainAscensionPoints() + "\n";
         _loc4_ += "<i>Ascension points - Dungeons Edition:</i> " + camp.possibleToGainAscensionPointsDungeons() + " / 22\n";
         _loc4_ += "<i>Ascension points - Quests Edition:</i> " + camp.possibleToGainAscensionPointsQuests() + " / 32\n";
         _loc4_ += "<i>Ascension points - Camp Structures Edition:</i> " + camp.possibleToGainAscensionPointsCampStructures() + " / " + (84 + SceneLib.ruinedTown.housesAscensionPoints()) + "\n";
         _loc4_ += "<i>Ascension points - Masteries Edition:</i> " + Math.round(camp.possibleToGainAscensionPointsMasteries()) + " (Dao of Elements: " + camp.possibleToGainAscensionPointsDaoOfElements() + " / 125)\n";
         _loc4_ += "<i>Ascension points - Kids Edition:</i> ~" + Math.round(camp.possibleToGainAscensionPointsChildren()) + " (" + camp.possibleToGainAscensionPointsChildren() + ")\n";
         _loc4_ += "<b>Ascensions:</b> " + flags[kFLAGS.NEW_GAME_PLUS_LEVEL] + "\n";
         if(_loc4_ != "")
         {
            outputText("\n<b><u>Miscellaneous Stats</u></b>\n" + _loc4_);
         }
         var _loc5_:String = "";
         if(player.statusEffectv3(StatusEffects.Marble) > 0)
         {
            _loc5_ += "<b>Marble Milk:</b> ";
            if(!player.hasPerk(PerkLib.MarbleResistant) && !player.hasPerk(PerkLib.MarblesMilk))
            {
               _loc5_ += Math.round(player.statusEffectv2(StatusEffects.Marble)) + "%\n";
            }
            else if(player.hasPerk(PerkLib.MarbleResistant))
            {
               _loc5_ += "0%\n";
            }
            else
            {
               _loc5_ += "100%\n";
            }
         }
         if(flags[kFLAGS.MINERVA_CORRUPTION_PROGRESS] >= 10 && flags[kFLAGS.MINERVA_CORRUPTED_CUM_ADDICTION] > 0)
         {
            _loc5_ += "<b>Minerva\'s Cum:</b> " + flags[kFLAGS.MINERVA_CORRUPTED_CUM_ADDICTION] * 20 + "%";
         }
         if(flags[kFLAGS.MINOCUM_INTAKES] > 0 || flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] > 0 || player.hasPerk(PerkLib.MinotaurCumAddict) || player.hasPerk(PerkLib.MinotaurCumResistance) || player.hasPerk(PerkLib.ManticoreCumAddict))
         {
            if(!player.hasPerk(PerkLib.MinotaurCumAddict))
            {
               _loc5_ += "<b>Minotaur Cum:</b> " + Math.round(flags[kFLAGS.MINOTAUR_CUM_ADDICTION_TRACKER] * 10) / 10 + "%\n";
            }
            else if(player.hasPerk(PerkLib.MinotaurCumResistance) || player.hasPerk(PerkLib.ManticoreCumAddict))
            {
               _loc5_ += "<b>Minotaur Cum:</b> 0% (Immune)\n";
            }
            else
            {
               _loc5_ += "<b>Minotaur Cum:</b> 100+%\n";
            }
         }
         if(player.tailType == Tail.MANTICORE_PUSSYTAIL)
         {
            _loc5_ += "<b>Manticore Hunger:</b> " + flags[kFLAGS.SEXUAL_FLUIDS_LEVEL] + "%\n";
         }
         if(_loc5_ != "")
         {
            outputText("\n<b><u>Addictions</u></b>\n" + _loc5_);
         }
         var _loc6_:String = "";
         if(player.inHeat)
         {
            _loc6_ += "Heat - " + Math.round(player.statusEffectv3(StatusEffects.Heat)) + " hours remaining\n";
         }
         if(player.inRut)
         {
            _loc6_ += "Rut - " + Math.round(player.statusEffectv3(StatusEffects.Rut)) + " hours remaining\n";
         }
         if(player.statusEffectv1(StatusEffects.BlessingOfDivineFera) > 0)
         {
            _loc6_ += "Blessing of Divine Agency - Fera: " + player.buff("FerasBlessing").getRemainingTicks() + " hours remaining (Your lust resistance and corruption gains are empowered by 15% and 100% under the guidance of Fera)\n";
         }
         if(player.statusEffectv1(StatusEffects.BlessingOfDivineMarae) > 0)
         {
            _loc6_ += "Blessing of Divine Agency - Marae: " + player.statusEffectv1(StatusEffects.BlessingOfDivineMarae) + " hours remaining (Your white magic is empowered by " + player.statusEffectv2(StatusEffects.BlessingOfDivineMarae) * 100 + "% under the guidance of Marae)\n";
         }
         if(player.statStore.hasBuff("TaothBlessing"))
         {
            _loc6_ += "Blessing of Divine Agency - Taoth: " + player.buff("TaothBlessing").getRemainingTicks() + " days remaining (Your speed is empowered by ~10% under the guidance of Taoth)\n";
         }
         if(player.statStore.hasBuff("FenrirBlessing"))
         {
            _loc6_ += "Blessing of Divine Agency - Fenrir: " + player.buff("FenrirBlessing").getRemainingTicks() + " days remaining (Your strength & toughness is empowered by ~10% under the guidance of Fenrir)\n";
         }
         if(player.statusEffectv1(StatusEffects.Luststick) > 0)
         {
            _loc6_ += "Luststick - " + Math.round(player.statusEffectv1(StatusEffects.Luststick)) + " hours remaining\n";
         }
         if(player.statusEffectv1(StatusEffects.LustStickApplied) > 0)
         {
            _loc6_ += "Luststick Application - " + Math.round(player.statusEffectv1(StatusEffects.LustStickApplied)) + " hours remaining\n";
         }
         if(player.statusEffectv1(StatusEffects.LustyTongue) > 0)
         {
            _loc6_ += "Lusty Tongue - " + Math.round(player.statusEffectv1(StatusEffects.LustyTongue)) + " hours remaining\n";
         }
         if(player.statusEffectv1(StatusEffects.BlackCatBeer) > 0)
         {
            _loc6_ += "Black Cat Beer - " + player.statusEffectv1(StatusEffects.BlackCatBeer) + " hours remaining (Lust resistance 20% lower, physical resistance 25% higher.)\n";
         }
         if(player.statusEffectv1(StatusEffects.AndysSmoke) > 0)
         {
            _loc6_ += "Andy\'s Pipe Smoke - " + player.statusEffectv1(StatusEffects.AndysSmoke) + " hours remaining (Speed temporarily lowered, intelligence temporarily increased.)\n";
         }
         if(player.statusEffectv1(StatusEffects.IzumisPipeSmoke) > 0)
         {
            _loc6_ += "Izumi\'s Pipe Smoke - " + player.statusEffectv1(StatusEffects.IzumisPipeSmoke) + " hours remaining. (Speed temporarily lowered.)\n";
         }
         if(player.statusEffectv1(StatusEffects.DrunkenPower) > 0)
         {
            _loc6_ += "Drunken Power - " + player.statusEffectv1(StatusEffects.DrunkenPower) + " hours remaining (Strength/libido temporarily increased, speed/intelligence temporarily lowered.)\n";
         }
         if(player.statusEffectv1(StatusEffects.UmasMassage) > 0)
         {
            _loc6_ += "Uma\'s Massage - " + player.statusEffectv3(StatusEffects.UmasMassage) + " hours remaining.\n";
         }
         if(player.statusEffectv1(StatusEffects.BathedInHotSpring) > 0)
         {
            _loc6_ += "Bathed in Hot Spring - " + player.statusEffectv1(StatusEffects.BathedInHotSpring) + " hours remaining. (Fatigue recovery rate 20% higher)\n";
         }
         if(player.statusEffectv1(StatusEffects.ShiraOfTheEastFoodBuff1) > 0)
         {
            _loc6_ += "Eating in \'Shira of the east\' restaurant effect - " + player.statusEffectv1(StatusEffects.ShiraOfTheEastFoodBuff1) + " hours remaining. (Increased stats and elemental resistance)\n";
         }
         if(player.statusEffectv1(StatusEffects.RaijuLightningStatus) > 0)
         {
            _loc6_ += "Raiju Lightning - " + player.statusEffectv1(StatusEffects.RaijuLightningStatus) + " hours remaining. (During masturbation: Increase lust rather than dropping and extends duration of this effect by a few hours. Can also cause uncontrolled transformations into a raiju.)\n";
         }
         if(player.statusEffectv1(StatusEffects.KonstantinArmorPolishing) > 0)
         {
            _loc6_ += "Armor Polishing - " + player.statusEffectv1(StatusEffects.KonstantinArmorPolishing) + " hours remaining. (+" + player.statusEffectv2(StatusEffects.KonstantinArmorPolishing) + "% to armor)\n";
         }
         if(player.statusEffectv1(StatusEffects.KonstantinWeaponSharpening) > 0)
         {
            _loc6_ += "Weapon Sharpening - " + player.statusEffectv1(StatusEffects.KonstantinWeaponSharpening) + " hours remaining. (+" + player.statusEffectv2(StatusEffects.KonstantinWeaponSharpening) + "% to melee weapon atk)\n";
         }
         if(player.statusEffectv1(StatusEffects.Dysfunction) > 0)
         {
            _loc6_ += "Dysfunction - " + player.statusEffectv1(StatusEffects.Dysfunction) + " hours remaining. (Disables masturbation)\n";
         }
         if(player.statusEffectv1(StatusEffects.HinezumiCoat) > 0)
         {
            _loc6_ += "Hinezumi Coat: Unarmed attacks deal minor fire damage and discharge lust (1 point per attack) when you are aroused above 50%.\n";
         }
         if(player.statusEffectv1(StatusEffects.Airweed) > 0)
         {
            _loc6_ += "Airweed: Water breathing for " + Math.round(player.statusEffectv1(StatusEffects.Airweed)) + " hours.\n";
         }
         if(player.statusEffectv1(StatusEffects.WendigoPsychosis) > 0)
         {
            _loc6_ += "Wendigo psychosis - " + player.statusEffectv1(StatusEffects.WendigoPsychosis) + " hours remaining.\n";
         }
         var _loc7_:VampireThirstEffect = player.statusEffectByType(StatusEffects.VampireThirst) as VampireThirstEffect;
         if(_loc7_ != null)
         {
            _loc6_ += "Vampire Thirst: " + _loc7_.value1 + "/" + _loc7_.maxThirst() + " ";
            if(_loc7_.currentBoost > 0)
            {
               _loc6_ += "(+" + _loc7_.currentBoost + " to str / spe / int / lib)";
            }
            _loc6_ += "\n";
         }
         if(player.statusEffectv2(StatusEffects.ArousalPotion) > 0)
         {
            _loc6_ += "Alraune perfume - " + player.statusEffectv2(StatusEffects.ArousalPotion) + " hours remaining.\n";
         }
         if(player.hasStatusEffect(StatusEffects.CombatWounds))
         {
            _loc6_ += "Combat wounds - missing " + player.statusEffectv1(StatusEffects.CombatWounds) * 100 + " % of max health.\n";
         }
         if(player.hasStatusEffect(StatusEffects.ArigeanInfected))
         {
            _loc6_ += "Mysterious Infection: You feel a bit under the weather...you should likely rest until it passes.\n";
         }
         if(player.buff("SoftIronIgnotPhysicalDefenseBuff").isPresent())
         {
            _loc6_ += "Physical Defense Buff (+15%) - " + player.buff("Soft Iron Ignot Physical Defense Buff").getRemainingTicks() + " hours remaining.\n";
         }
         if(player.buff("LightBronzeBarMagicDefenseAndPoisonResistanceBuff").isPresent())
         {
            _loc6_ += "Magic Defense Buff (+15%), Poison Resistance Buff (+40%) - " + player.buff("Light Bronze Bar Magic Defense And Poison Resistance Buff").getRemainingTicks() + " hours remaining.\n";
         }
         if(player.buff("EbonbloomAlloyIngotPhysicalAndMagicDefenseBuff").isPresent())
         {
            _loc6_ += "Physical & Magic Defense Buff (+25%) - " + player.buff("Ebonbloom Alloy Ingot Physical And Magic Defense Buff").getRemainingTicks() + " hours remaining.\n";
         }
         if(player.hasStatusEffect(StatusEffects.FontOfCorruption))
         {
            _loc6_ += "Font of corruption - Your body overflows with corruption, +10% lust damage - " + player.statusEffectv1(StatusEffects.FontOfCorruption) + " days remaining\n";
         }
         if(player.hasPerk(PerkLib.AbsorbNutrient) && player.perkv4(PerkLib.AbsorbNutrient) > 0)
         {
            _loc6_ += "Metabolic boost Buff (increase esper powers by 20%) - " + player.perkv4(PerkLib.AbsorbNutrient) + " hours remaining.\n";
         }
         if(player.statusEffectv1(StatusEffects.Bammed1) > 0)
         {
            if(player.statusEffectv1(StatusEffects.Bammed1) == 3)
            {
               _loc6_ += "Bammed <b>(Disables melee attacks permanently)</b>\n";
            }
            else
            {
               _loc6_ += "Bammed - " + player.statusEffectv3(StatusEffects.Bammed1) + " hours remaining. (Disables melee attacks)\n";
            }
         }
         if(player.statusEffectv2(StatusEffects.Bammed1) > 0)
         {
            if(player.statusEffectv2(StatusEffects.Bammed1) == 3)
            {
               _loc6_ += "Bammed <b>(Disables range attacks permanently)</b>\n";
            }
            else
            {
               _loc6_ += "Bammed - " + player.statusEffectv4(StatusEffects.Bammed1) + " hours remaining. (Disables range attacks)\n";
            }
         }
         if(player.statusEffectv1(StatusEffects.Bammed2) > 0)
         {
            if(player.statusEffectv1(StatusEffects.Bammed2) == 3)
            {
               _loc6_ += "Bammed <b>(Disables physical specials permanently)</b>\n";
            }
            else
            {
               _loc6_ += "Bammed - " + player.statusEffectv3(StatusEffects.Bammed2) + " hours remaining. (Disables physical specials)\n";
            }
         }
         if(player.statusEffectv2(StatusEffects.Bammed2) > 0)
         {
            if(player.statusEffectv2(StatusEffects.Bammed2) == 3)
            {
               _loc6_ += "Bammed <b>(Disables magic specials permanently)</b>\n";
            }
            else
            {
               _loc6_ += "Bammed - " + player.statusEffectv4(StatusEffects.Bammed2) + " hours remaining. (Disables magic specials)\n";
            }
         }
         if(_loc6_ != "")
         {
            outputText("\n<b><u>Ongoing Status Effects / Buffs</u></b>\n" + _loc6_);
         }
         this.statsMenu(5);
         if(player.statPoints > 0)
         {
            outputText("\n\n<b>You have " + num2Text(player.statPoints) + " attribute point" + (player.statPoints == 1 ? "" : "s") + " to distribute.</b>");
            addButton(1,"Stat Up",this.attributeMenu);
         }
      }
      
      public function displayStatsAbilities(param1:Class = null, param2:int = 4) : void
      {
         var _loc4_:CombatAbility = null;
         clearOutput();
         var _loc3_:Array = [];
         if(!param1)
         {
            _loc3_ = player.knownAbilities();
         }
         else
         {
            _loc3_ = player.knownAbilitiesOfClass(param1);
         }
         for each(_loc4_ in _loc3_)
         {
            outputText("<font size=\"24\" face=\"Georgia\"><u><b>" + _loc4_.name + "</b></u></font>");
            outputText(" " + _loc4_.catObject.name + "\n");
            outputText(_loc4_.fullDescription(null));
            outputText("\n\n");
         }
         this.statsMenu(param2);
      }
      
      public function displayStatsCombat() : void
      {
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc20_:String = null;
         spriteSelect(null);
         clearOutput();
         displayHeader("Combat Stats");
         var _loc1_:String = "";
         var _loc2_:Number = combat.meleeAccuracyMain();
         var _loc3_:Number = combat.meleeAccuracyOff();
         var _loc4_:Number = combat.meleeAccuracyPenalty();
         var _loc5_:Number = combat.arrowsAccuracy();
         var _loc6_:Number = combat.arrowsAccuracyPenalty();
         var _loc7_:Number = combat.firearmsAccuracy();
         var _loc8_:Number = combat.firearmsAccuracyPenalty();
         _loc1_ += "<b>Resistance (Physical):</b> " + (100 - Math.round(player.damagePercent())) + "%\n";
         _loc1_ += "<b>Resistance (Magic):</b> " + (100 - Math.round(player.damageMagicalPercent())) + "%\n";
         _loc1_ += "<i>Resistance (Fire):</i> " + (100 - Math.round(player.damageFirePercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfFire) && player.statusEffectv4(StatusEffects.DaoOfFire) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfFire) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Ice):</i> " + (100 - Math.round(player.damageIcePercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfIce) && player.statusEffectv4(StatusEffects.DaoOfIce) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfIce) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Lightning):</i> " + (100 - Math.round(player.damageLightningPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfLightning) && player.statusEffectv4(StatusEffects.DaoOfLightning) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfLightning) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Darkness):</i> " + (100 - Math.round(player.damageDarknessPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfDarkness) && player.statusEffectv4(StatusEffects.DaoOfDarkness) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfDarkness) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Poison):</i> " + (100 - Math.round(player.damagePoisonPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfPoison) && player.statusEffectv4(StatusEffects.DaoOfPoison) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfPoison) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Wind):</i> " + (100 - Math.round(player.damageWindPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfWind) && player.statusEffectv4(StatusEffects.DaoOfWind) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfWind) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Water):</i> " + (100 - Math.round(player.damageWaterPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfWater) && player.statusEffectv4(StatusEffects.DaoOfWater) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfWater) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Earth):</i> " + (100 - Math.round(player.damageEarthPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfEarth) && player.statusEffectv4(StatusEffects.DaoOfEarth) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfEarth) + "%)" : "") + "\n";
         _loc1_ += "<i>Resistance (Acid):</i> " + (100 - Math.round(player.damageAcidPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfAcid) && player.statusEffectv4(StatusEffects.DaoOfAcid) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfAcid) + "%)" : "") + "\n";
         _loc1_ += "<b>Resistance (Lust):</b> " + (100 - Math.round(CoC.instance.player.lustPercent())) + "%\n";
         _loc1_ += "<i>Resistance (Psychic):</i> " + (100 - Math.round(player.damagePsychicPercent())) + "%" + (player.hasStatusEffect(StatusEffects.DaoOfIllusions) && player.statusEffectv4(StatusEffects.DaoOfIllusions) > 0 ? " (" + player.statusEffectv4(StatusEffects.DaoOfIllusions) + "%)" : "") + "\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Physical DR from armor:</b> 1 / " + round(player.damagePercentArmor(),2) + "\n";
         _loc1_ += "<b>Magical DR from armor:</b> 1 / " + round(player.damagePercentMRes(),2) + "\n";
         _loc1_ += "<b>DR from toughness / toughness-focused jobs:</b> 1 / " + player.toughnessDamageMultiplier() + "\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Spells Effect Multiplier:</b> " + Math.round(100 * combat.spellMod()) + "%\n";
         _loc1_ += "<b>Spells Cost:</b> " + combat.spellCost(100) + "%\n";
         _loc1_ += "<b>White Spells Effect Multiplier:</b> " + Math.round(100 * combat.spellModWhite()) + "%\n";
         _loc1_ += "<b>White Spells Cost:</b> " + combat.spellCostWhite(100) + "%\n";
         _loc1_ += "<b>White Spells Cooldown (tier 1):</b> " + combat.spellWhiteCooldown() + " turns\n";
         _loc1_ += "<b>White Spells Cooldown (tier 2):</b> " + combat.spellWhiteTier2Cooldown() + " turns\n";
         _loc1_ += "<b>Black Spells Effect Multiplier:</b> " + Math.round(100 * combat.spellModBlack()) + "%\n";
         _loc1_ += "<b>Black Spells Cost:</b> " + combat.spellCostBlack(100) + "%\n";
         _loc1_ += "<b>Black Spells Cooldown (tier 1):</b> " + combat.spellBlackCooldown() + " turns\n";
         _loc1_ += "<b>Black Spells Cooldown (tier 2):</b> " + combat.spellBlackTier2Cooldown() + " turns\n";
         _loc1_ += "<b>Grey Spells Effect Multiplier:</b> " + Math.round(100 * combat.spellModGrey()) + "%\n";
         _loc1_ += "<b>Grey Spells Cost:</b> " + combat.spellCostGrey(100) + "%\n";
         _loc1_ += "<b>Grey Spells Cooldown (tier 1):</b> " + combat.spellGreyCooldown() + " turns\n";
         _loc1_ += "<b>Grey Spells Cooldown (tier 2):</b> " + combat.spellGreyTier2Cooldown() + " turns\n";
         _loc1_ += "<b>Blood Spells/Soulskills Effect Multiplier:</b> " + Math.round(100 * combat.spellModBlood()) + "%\n";
         _loc1_ += "<b>Blood Spells/Soulskills Cost:</b> " + combat.spellCostBlood(100) + "%\n";
         _loc1_ += "<b>Green Spells Effect Multiplier:</b> " + Math.round(100 * combat.spellModGreen()) + "%\n";
         _loc1_ += "<b>Green Spells Cost:</b> " + combat.spellCostGreen(100) + "%\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Heals Effect Multiplier:</b> " + Math.round(100 * combat.healMod()) + "%\n";
         _loc1_ += "<b>Heals Cost:</b> " + combat.healCost(100) + "%\n";
         _loc1_ += "<b>White Heals Effect Multiplier:</b> " + Math.round(100 * combat.healModWhite()) + "%\n";
         _loc1_ += "<b>White Heals Cost:</b> " + combat.healCostWhite(100) + "%\n";
         _loc1_ += "<b>Black Heals Effect Multiplier:</b> " + Math.round(100 * combat.healModBlack()) + "%\n";
         _loc1_ += "<b>Black Heals Cost:</b> " + combat.healCostBlack(100) + "%\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Melee Physical Attacks Multiplier:</b> " + Math.round(100 * combat.meleePhysicalForce()) + "%\n";
         _loc1_ += "<b>Accuracy of main hand (1st melee attack):</b> " + _loc2_ / 2 + "%\n";
         var _loc9_:int = player.calculateMultiAttacks();
         if(_loc9_ >= 2)
         {
            _loc1_ += "<b>Accuracy (2nd melee attack):</b> " + (_loc2_ / 2 - _loc4_) + "%\n";
         }
         if(_loc9_ >= 3)
         {
            _loc1_ += "<b>Accuracy (3rd melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 2) + "%\n";
         }
         if(_loc9_ >= 4)
         {
            _loc1_ += "<b>Accuracy (4th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 3) + "%\n";
         }
         if(_loc9_ >= 5)
         {
            _loc1_ += "<b>Accuracy (5th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 4) + "%\n";
         }
         if(_loc9_ >= 6)
         {
            _loc1_ += "<b>Accuracy (6th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 5) + "%\n";
         }
         if(_loc9_ >= 7)
         {
            _loc1_ += "<b>Accuracy (7th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 6) + "%\n";
         }
         if(_loc9_ >= 8)
         {
            _loc1_ += "<b>Accuracy (8th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 7) + "%\n";
         }
         if(_loc9_ >= 9)
         {
            _loc1_ += "<b>Accuracy (9th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 8) + "%\n";
         }
         if(_loc9_ >= 10)
         {
            _loc1_ += "<b>Accuracy (10th melee attack):</b> " + (_loc2_ / 2 - _loc4_ * 9) + "%\n";
         }
         _loc1_ += "<b>Accuracy of off hand (1st melee attack):</b> " + _loc3_ / 2 + "%\n";
         var _loc10_:int = player.calculateMultiAttacks();
         if(_loc10_ >= 2)
         {
            _loc1_ += "<b>Accuracy (2nd melee attack):</b> " + (_loc3_ / 2 - _loc4_) + "%\n";
         }
         if(_loc10_ >= 3)
         {
            _loc1_ += "<b>Accuracy (3rd melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 2) + "%\n";
         }
         if(_loc10_ >= 4)
         {
            _loc1_ += "<b>Accuracy (4th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 3) + "%\n";
         }
         if(_loc10_ >= 5)
         {
            _loc1_ += "<b>Accuracy (5th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 4) + "%\n";
         }
         if(_loc10_ >= 6)
         {
            _loc1_ += "<b>Accuracy (6th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 5) + "%\n";
         }
         if(_loc10_ >= 7)
         {
            _loc1_ += "<b>Accuracy (7th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 6) + "%\n";
         }
         if(_loc10_ >= 8)
         {
            _loc1_ += "<b>Accuracy (8th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 7) + "%\n";
         }
         if(_loc10_ >= 9)
         {
            _loc1_ += "<b>Accuracy (9th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 8) + "%\n";
         }
         if(_loc10_ >= 10)
         {
            _loc1_ += "<b>Accuracy (10th melee attack):</b> " + (_loc3_ / 2 - _loc4_ * 9) + "%\n";
         }
         _loc1_ += "<i>(All accuracy values above include bonuses to accuracy from Mastery for currently equipped type of melee weapon)\n(They do not include the penalty for using dual weapons, that is " + combat.meleeDualWieldAccuracyPenalty() + "% (addictive) to each attack)</i>\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Range Physical Attacks Multiplier:</b> " + Math.round(100 * combat.rangePhysicalForce()) + "%\n";
         _loc1_ += "<b>Firearms Attacks Multiplier:</b> " + Math.round(100 * combat.firearmsForce()) + "%\n";
         if(player.statusEffectv1(StatusEffects.Kelt) > 0)
         {
            _loc18_ = Math.round(player.statusEffectv1(StatusEffects.Kelt));
            _loc19_ = 100;
            _loc20_ = "Basic";
            if(player.statusEffectv1(StatusEffects.Kindra) > 0)
            {
               _loc18_ += Math.round(player.statusEffectv1(StatusEffects.Kindra));
               _loc19_ += 75;
               _loc20_ = "Low-Advanced";
               if(player.statusEffectv1(StatusEffects.Kindra) > 75)
               {
                  _loc19_ += 75;
                  _loc20_ = "Advanced";
               }
            }
            _loc1_ += "<b>Ranged Weapon Skill:</b> " + _loc18_ + " / " + _loc19_ + " (" + _loc20_ + ")\n";
         }
         else
         {
            _loc1_ += "<b>Ranged Weapon Skill:</b> 0 / 100\n";
         }
         _loc1_ += "<b>Telekinesis Throw Cost (Fatigue): </b> " + combat.oneThrowTotalCost() + "\n";
         _loc1_ += "<b>One Bullet Reload Cost (Fatigue): </b> " + combat.oneBulletReloadCost() + "\n";
         _loc1_ += "<b>Bow Accuracy (1st range attack):</b> " + _loc5_ / 2 + "%\n";
         var _loc11_:int = combat.maxBowAttacks();
         if(_loc11_ >= 2)
         {
            _loc1_ += "<b>Bow Accuracy (2nd range attack):</b> " + (_loc5_ / 2 - _loc6_) + "%\n";
         }
         if(_loc11_ >= 3)
         {
            _loc1_ += "<b>Bow Accuracy (3rd range attack):</b> " + (_loc5_ / 2 - _loc6_ * 2) + "%\n";
         }
         if(_loc11_ >= 4)
         {
            _loc1_ += "<b>Bow Accuracy (4th range attack):</b> " + (_loc5_ / 2 - _loc6_ * 3) + "%\n";
         }
         if(_loc11_ >= 5)
         {
            _loc1_ += "<b>Bow Accuracy (5th range attack):</b> " + (_loc5_ / 2 - _loc6_ * 4) + "%\n";
         }
         if(_loc11_ >= 6)
         {
            _loc1_ += "<b>Bow Accuracy (6th range attack):</b> " + (_loc5_ / 2 - _loc6_ * 5) + "%\n";
         }
         _loc1_ += "<b>Crossbow Accuracy (1st range attack):</b> " + _loc5_ / 2 + "%\n";
         var _loc12_:int = combat.maxCrossbowAttacks();
         if(_loc12_ >= 2)
         {
            _loc1_ += "<b>Crossbow Accuracy (2nd range attack):</b> " + (_loc5_ / 2 - _loc6_) + "%\n";
         }
         if(_loc12_ >= 3)
         {
            _loc1_ += "<b>Crossbow Accuracy (3rd range attack):</b> " + (_loc5_ / 2 - _loc6_ * 2) + "%\n";
         }
         _loc1_ += "<i>(All accuracy values above include bonuses to accuracy from Archery Mastery)</i>\n";
         _loc1_ += "<b>Throwing Weapon Accuracy (1st range attack):</b> " + combat.throwingAccuracy() / 2 + "%\n";
         var _loc13_:int = combat.maxThrowingAttacks();
         if(_loc13_ >= 2)
         {
            _loc1_ += "<b>Throwing Weapon Accuracy (2nd range attack):</b> " + (combat.throwingAccuracy() / 2 - 15) + "%\n";
         }
         if(_loc13_ >= 3)
         {
            _loc1_ += "<b>Throwing Weapon Accuracy (3rd range attack):</b> " + (combat.throwingAccuracy() / 2 - 30) + "%\n";
         }
         _loc1_ += "<i>(All accuracy values above include bonuses to accuracy from Throwing Weapons Mastery)</i>\n";
         _loc1_ += "<b>Firearms Accuracy (1st range attack):</b> " + _loc7_ / 2 + "%\n";
         var _loc14_:int = combat.maxFirearmsAttacks();
         if(_loc14_ >= 2)
         {
            _loc1_ += "<b>Firearms Accuracy (2nd range attack):</b> " + (_loc7_ / 2 - _loc8_) + "%\n";
         }
         if(_loc14_ >= 3)
         {
            _loc1_ += "<b>Firearms Accuracy (3rd range attack):</b> " + (_loc7_ / 2 - _loc8_ * 2) + "%\n";
         }
         if(_loc14_ >= 4)
         {
            _loc1_ += "<b>Firearms Accuracy (4th range attack):</b> " + (_loc7_ / 2 - _loc8_ * 3) + "%\n";
         }
         if(_loc14_ >= 5)
         {
            _loc1_ += "<b>Firearms Accuracy (5th range attack):</b> " + (_loc7_ / 2 - _loc8_ * 4) + "%\n";
            _loc1_ += "<b>Firearms Accuracy (6th range attack):</b> " + (_loc7_ / 2 - _loc8_ * 5) + "%\n";
         }
         _loc1_ += "<i>(All accuracy values above include bonuses to accuracy from Firearms Mastery)\n(They not include the penalty for using dual firearms, that is " + combat.firearmsDualWieldAccuracyPenalty() + "% (addictive) to each shoot)</i>\n";
         _loc1_ += "\n";
         if(player.hasPerk(PerkLib.FlyingSwordPath))
         {
            _loc1_ += "<b>Cost of flying on Flying Sword (Soulforce / per turn): </b> " + combat.flyingSwordUseCost() + "\n";
            _loc1_ += "<b>Flying Sword Attack Cost (Soulforce / per attack): </b> " + combat.flyingSwordAttackCost() + "\n";
         }
         if(player.hasPerk(PerkLib.GclassHeavenTribulationSurvivor))
         {
            _loc1_ += "<b>Cost of flying without Flying Sword (Soulforce / per turn): </b> " + combat.flyingWithSoulforceCost() + "\n";
         }
         _loc1_ += "<b>Soulskill Effect Multiplier:</b> " + Math.round(100 * combat.soulskillMod()) + "%\n";
         _loc1_ += "<b>Physical Soulskill Effect Multiplier:</b> " + Math.round(100 * combat.soulskillPhysicalMod()) + "%\n";
         _loc1_ += "<b>Magical Soulskill Effect Multiplier:</b> " + Math.round(100 * combat.soulskillMagicalMod()) + "%\n";
         _loc1_ += "<b>Soulskill Cost:</b> " + Math.round(100 * combat.soulskillCost() * combat.soulskillcostmulti()) + "%\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Tease Damage buff:</b> +" + player.teaseDmgStat.value + "\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Unarmed:</b> +" + combat.unarmedAttack() + "\n";
         _loc1_ += "<b>Venom/Web:</b> " + Math.floor(player.tailVenom) + " / " + player.maxVenom() + "\n";
         _loc1_ += "<b>Venom/Web Recharge:</b> +" + combat.venomCombatRecharge2() + " / turn, +" + Math.round(combat.venomCombatRecharge2() * 0.1) + " / 5 minutes\n";
         _loc1_ += "<b>Max lvl diff between PC and Enemy to still deal 100%:</b> +" + combat.playerLevelAdjustment() + "\n";
         _loc1_ += "\n";
         var _loc15_:Object = player.getAllMinStats();
         _loc1_ += "<b>Strength Cap:</b> " + Math.floor(player.strStat.max) + "\n";
         _loc1_ += "<i>Ghost Strength:</i> +" + Math.floor(combat.ghostStrength()) + "\n";
         _loc1_ += "<b>Toughness Cap:</b> " + Math.floor(player.touStat.max) + "\n";
         _loc1_ += "<i>Ghost Toughness:</i> +" + Math.floor(combat.ghostToughness()) + "\n";
         _loc1_ += "<b>Speed Cap:</b> " + Math.floor(player.speStat.max) + "\n";
         _loc1_ += "<i>Ghost Speed:</i> +" + Math.floor(combat.ghostSpeed()) + "\n";
         _loc1_ += "<b>Intelligence Cap:</b> " + Math.floor(player.intStat.max) + "\n";
         _loc1_ += "<b>Wisdom Cap:</b> " + Math.floor(player.wisStat.max) + "\n";
         _loc1_ += "<b>Libido Cap:</b> " + Math.floor(player.libStat.max) + "\n";
         _loc1_ += "<i>Effective Libido:</i> " + Math.floor(player.effectiveLibido()) + "\n";
         _loc1_ += "<i>Libido Minimum:</i> " + _loc15_.lib + "\n";
         _loc1_ += "<b>Sensitivity Cap:</b> " + Math.floor(player.sensStat.max) + "\n";
         _loc1_ += "<i>Effective Sensitivity:</i> " + Math.floor(player.effectiveSensitivity()) + "\n";
         _loc1_ += "<i>Sensitivity Minimum:</i> " + _loc15_.sens + "\n";
         _loc1_ += "<i>Corruption Minimum:</i> " + _loc15_.cor + "\n";
         _loc1_ += "\n";
         _loc1_ += "<b>HP Regeneration (%):</b> ~ " + combat.PercentBasedRegeneration() + " % / " + combat.maximumRegeneration() + " % (turn), ~ " + Math.round(combat.PercentBasedRegeneration() * 1.2) + " % / " + Math.round(combat.maximumRegeneration() * 1.2) + " % (hour)\n";
         _loc1_ += "<b>HP Regeneration (Total):</b> ~ " + Math.round(player.maxHP() * combat.PercentBasedRegeneration() / 100 + combat.nonPercentBasedRegeneration()) + " HP / turn, ~ " + Math.round((player.maxHP() * combat.PercentBasedRegeneration() / 100 + combat.nonPercentBasedRegeneration()) * 0.1) + " HP / 5 minutes\n";
         _loc1_ += "<b>Fatigue Recovery:</b> " + combat.fatigueRecovery2() + " / turn, " + Math.round(combat.fatigueRecovery2() * 0.1) + " / 5 minutes\n";
         _loc1_ += "<b>Wrath Generation:</b> " + combat.wrathregeneration2() * 2 + " / turn, " + (player.hasPerk(PerkLib.AbsoluteStrength) ? "" + Math.round(combat.wrathregeneration2() * 0.1) + "" : "-60%") + " / hour\n";
         _loc1_ += "<b>Mana Regeneration:</b> " + Math.round(combat.manaregeneration2() * combat.manaRecoveryMultiplier()) + " / turn, " + Math.round(combat.manaregeneration2() * combat.manaRecoveryMultiplier() * 0.1) + " / 5 minutes\n";
         _loc1_ += "<b>Soulforce Regeneration:</b> " + Math.round(combat.soulforceregeneration2() * combat.soulforceRecoveryMultiplier()) + " / turn, " + Math.round(combat.soulforceregeneration2() * combat.soulforceRecoveryMultiplier() * 0.1) + " / 5 minutes\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Minimum HP (reaching it means HP based defeat):</b> " + player.minHP() + "\n";
         _loc1_ += "<b>Maximum Safe Wrath I (threshold after which spells are inaccessible):</b> " + player.maxSafeWrathSpellcasting() + "\n";
         _loc1_ += "<b>Maximum Safe Wrath II (threshold after which magic soulskills are inaccessible):</b> " + player.maxSafeWrathMagicalAbilities() + "\n";
         _loc1_ += "<b>Over HP (HP amount that can be reached beyond the default 100% of Health bar):</b> " + (player.maxOverHP() - player.maxHP()) + "\n";
         _loc1_ += "<b>Over Lust (Lust amount that can be reached beyond the default 100% of Lust bar):</b> " + (player.maxOverLust() - player.maxLust()) + "\n";
         _loc1_ += "<b>Over Fatigue (Fatigue amount that can be reached beyond the default 100% of Fatigue bar):</b> " + (player.maxOverFatigue() - player.maxFatigue()) + "\n";
         _loc1_ += "<b>Over Wrath (Wrath amount that can be reached beyond the default 100% of Wrath bar):</b> " + (player.maxOverWrath() - player.maxWrath()) + "\n";
         _loc1_ += "<b>Over Mana (Mana amount that can be reached beyond the default 100% of Mana bar):</b> " + (player.maxOverMana() - player.maxMana()) + "\n";
         _loc1_ += "<b>Over Soulforce (Soulforce amount that can be reached beyond the default 100% of Soulforce bar):</b> " + (player.maxOverSoulforce() - player.maxSoulforce()) + "\n";
         _loc1_ += "\n";
         _loc1_ += "<b>Base evasion:</b> " + player.getEvasionChance() + " %\n";
         _loc1_ += "<b>Base block chance:</b> " + combat.combatBlock2() + " %\n";
         _loc1_ += "<b>Base parry chance:</b> " + combat.combatParry2() + " %\n";
         _loc1_ += "<b>Base physical attacks critical chance:</b> " + 5 * combat.combatPhysicalCritical() + " %\n";
         _loc1_ += "<b>Base magical attacks critical chance:</b> " + 5 * combat.combatMagicalCritical() + " %\n";
         _loc1_ += "<b>Base main hand critical chance:</b> " + 5 * combat.calculateCrit2() + " %\n";
         _loc1_ += "<b>Base off hand critical chance:</b> " + 5 * combat.calculateCritOff2() + " %\n";
         var _loc16_:VampireThirstEffect = player.statusEffectByType(StatusEffects.VampireThirst) as VampireThirstEffect;
         if(_loc16_ != null)
         {
            _loc1_ += "<b>Vampire Thirst:</b> " + _loc16_.value1 + "/" + _loc16_.maxThirst() + " ";
            if(_loc16_.currentBoost > 0)
            {
               _loc1_ += "(+" + _loc16_.currentBoost + " to str / spe / int / lib)";
            }
            _loc1_ += "\n";
         }
         if(_loc1_ != "")
         {
            outputText("\n<b><u>Combat Stats</u></b>\n" + _loc1_);
         }
         var _loc17_:String = "";
         _loc17_ += "<b>Thieves:</b> " + flags[kFLAGS.THIEFS_KILLED] + "\n";
         _loc17_ += "<b>Goblins:</b> " + flags[kFLAGS.GOBLINS_KILLED] + "\n";
         _loc17_ += "<b>Hellhounds:</b> " + flags[kFLAGS.HELLHOUNDS_KILLED] + "\n";
         if(player.hasStatusEffect(StatusEffects.SoulEaterCounters1))
         {
            _loc17_ += "<b>Hollows:</b> " + player.statusEffectv2(StatusEffects.SoulEaterCounters1) + "\n";
         }
         _loc17_ += "<b>Imps:</b> " + flags[kFLAGS.IMPS_KILLED] + "\n";
         _loc17_ += "<b>Minotaurs:</b> " + flags[kFLAGS.MINOTAURS_KILLED] + "\n";
         _loc17_ += "<b>True Demons:</b> " + flags[kFLAGS.TRUE_DEMONS_KILLED] + "\n";
         if(player.hasStatusEffect(StatusEffects.SoulEaterCounters1))
         {
            _loc17_ += "<b>Other enemies:</b> " + player.statusEffectv1(StatusEffects.SoulEaterCounters1) + "\n";
            _loc17_ += "<b>Souleater kill count:</b> " + (player.statusEffectv1(StatusEffects.SoulEaterCounters1) + player.statusEffectv2(StatusEffects.SoulEaterCounters1) + player.statusEffectv3(StatusEffects.SoulEaterCounters1)) + "\n";
         }
         _loc17_ += "<i>Total kill count: " + player.enemiesKillCount() + "</i>\n";
         if(_loc17_ != "")
         {
            outputText("\n<b><u>Kill Counters</u></b>\n" + _loc17_);
         }
         this.statsMenu(6);
      }
      
      public function displayStatsNpcs() : void
      {
         var _loc7_:Number = NaN;
         spriteSelect(null);
         clearOutput();
         displayHeader("NPC\'s Stats");
         var _loc1_:String = "";
         if(flags[kFLAGS.AIKO_TIMES_MET] > 0)
         {
            _loc1_ += "<b>Aiko Affection:</b> " + flags[kFLAGS.AIKO_AFFECTION] + "\n";
            if(flags[kFLAGS.AIKO_CORRUPTION_ACTIVE] > 0)
            {
               _loc1_ += "<b>Aiko Corruption:</b> " + flags[kFLAGS.AIKO_CORRUPTION] + "\n";
            }
         }
         if(flags[kFLAGS.ALVINA_FOLLOWER] > 12)
         {
            _loc1_ += "<b>Alvina\'s Relationship Level:</b> " + (flags[kFLAGS.ALVINA_FOLLOWER] >= 20 ? "Lover" : "Follower") + "\n";
         }
         if(SceneLib.anzu.anzuRelationshipLevel() > 0)
         {
            _loc1_ += "<b>Anzu\'s Affection:</b> " + flags[kFLAGS.ANZU_AFFECTION] + "%\n";
            _loc1_ += "<b>Anzu\'s Relationship Level:</b> " + (flags[kFLAGS.ANZU_RELATIONSHIP_LEVEL] == 1 ? "Acquaintances" : (flags[kFLAGS.ANZU_RELATIONSHIP_LEVEL] == 2 ? "Friend" : (flags[kFLAGS.ANZU_RELATIONSHIP_LEVEL] == 3 ? "Close Friend" : (flags[kFLAGS.ANZU_RELATIONSHIP_LEVEL] == 4 ? "Lover" : "Undefined")))) + "\n";
         }
         if(flags[kFLAGS.ARIAN_PARK] > 0)
         {
            _loc1_ += "<b>Arian\'s Health:</b> " + Math.round(SceneLib.arianScene.arianHealth()) + "\n";
         }
         if(flags[kFLAGS.ARIAN_VIRGIN] > 0)
         {
            _loc1_ += "<b>Arian Sex Counter:</b> " + Math.round(flags[kFLAGS.ARIAN_VIRGIN]) + "\n";
         }
         if(flags[kFLAGS.AURORA_LVL] >= 1)
         {
            _loc1_ += this.getNPCLevel("Aurora",1,1,4,6,flags[kFLAGS.AURORA_LVL]);
         }
         if(BelisaFollower.BelisaEncounternum > 0)
         {
            _loc1_ += "<b>Belisa Affection:</b> " + BelisaFollower.BelisaAffectionMeter + "%\n";
            _loc1_ += this.getNPCLevel("Belisa",20,0,20,6,flags[kFLAGS.BELISA_LVL_UP]);
         }
         if(SceneLib.bazaar.benoit.benoitAffection() > 0)
         {
            _loc1_ += "<b>" + SceneLib.bazaar.benoit.benoitMF("Benoit","Benoite") + " Affection:</b> " + Math.round(SceneLib.bazaar.benoit.benoitAffection()) + "%\n";
         }
         if(flags[kFLAGS.BROOKE_MET] > 0)
         {
            _loc1_ += "<b>Brooke Affection:</b> " + Math.round(SceneLib.telAdre.brooke.brookeAffection()) + "\n";
         }
         if(flags[kFLAGS.CEANI_AFFECTION] > 0)
         {
            _loc1_ += "<b>Ceani Affection:</b> " + Math.round(flags[kFLAGS.CEANI_AFFECTION]) + "%\n";
         }
         if(flags[kFLAGS.CEANI_FOLLOWER] == 1)
         {
            _loc1_ += this.getNPCLevel("Ceani",84,3,12,6,flags[kFLAGS.CEANI_LVL_UP]);
         }
         if(flags[kFLAGS.CHARYBDIS_FOLLOWER] > 0)
         {
            _loc1_ += "<b>Charybdis Affection:</b> " + CharybdisFollower.CharyAffectionMeter + "%\n";
         }
         if(CharybdisFollower.CharyVocalTrained >= 1)
         {
            _loc1_ += "<b>Vocal Training sessions with Charybdis:</b> " + CharybdisFollower.CharyVocalTrained + " / 35\n";
         }
         if(flags[kFLAGS.CHI_CHI_AFFECTION] > 0)
         {
            _loc1_ += "<b>Chi Chi Affection:</b> " + Math.round(flags[kFLAGS.CHI_CHI_AFFECTION]) + "%\n";
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] == 6)
            {
               _loc1_ += "<b>Chi Chi status:</b> Wife\n";
            }
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] == 5)
            {
               _loc1_ += "<b>Chi Chi status:</b> [font-dred]Taken Away by Chon Lao[/font]\n";
            }
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] == 3)
            {
               _loc1_ += "<b>Chi Chi status:</b> Lover\n";
            }
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] == 2)
            {
               _loc1_ += "<b>Chi Chi status:</b> [font-dred]Dead[/font]\n";
            }
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] < 2)
            {
               _loc1_ += "<b>Chi Chi status:</b> Apprentice\n";
            }
            if(flags[kFLAGS.CHI_CHI_FOLLOWER] >= 3)
            {
               if(flags[kFLAGS.CHI_CHI_LVL_UP] == 18)
               {
                  _loc1_ += "<b>Chi Chi lvl:</b> 136 (current max lvl)\n";
               }
               else if(flags[kFLAGS.CHI_CHI_LVL_UP] < 2)
               {
                  _loc1_ += "<b>Chi Chi lvl:</b> 22\n";
               }
               else if(flags[kFLAGS.CHI_CHI_LVL_UP] == 2)
               {
                  _loc1_ += "<b>Chi Chi lvl:</b> 31\n";
               }
               else
               {
                  _loc1_ += this.getNPCLevel("Chi Chi",31,3,18,6,flags[kFLAGS.CHI_CHI_LVL_UP]);
               }
            }
         }
         if(flags[kFLAGS.CERAPH_OWNED_DICKS] + flags[kFLAGS.CERAPH_OWNED_PUSSIES] + flags[kFLAGS.CERAPH_OWNED_TITS] > 0)
         {
            _loc1_ += "<b>Body Parts Taken By Ceraph:</b> " + (flags[kFLAGS.CERAPH_OWNED_DICKS] + flags[kFLAGS.CERAPH_OWNED_PUSSIES] + flags[kFLAGS.CERAPH_OWNED_TITS]) + "\n";
         }
         if(flags[kFLAGS.DINAH_LVL_UP] > 0.5)
         {
            _loc1_ += "<b>Dinah Affection:</b> " + Math.round(flags[kFLAGS.DINAH_AFFECTION]) + "%\n";
            _loc1_ += "<b>Dinah Spells Casted:</b> " + flags[kFLAGS.DINAH_SPELLS_CASTED] + "\n";
            if(flags[kFLAGS.DINAH_LVL_UP] == 9)
            {
               _loc1_ += "<b>Dinah lvl:</b> 56 (current max lvl)\n";
            }
            else if(flags[kFLAGS.DINAH_LVL_UP] == 1)
            {
               _loc1_ += "<b>Dinah lvl:</b> 8\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Dinah",8,1,9,6,flags[kFLAGS.DINAH_LVL_UP]);
            }
         }
         if(flags[kFLAGS.ETNA_AFFECTION] > 0)
         {
            _loc1_ += "<b>Etna Affection:</b> " + Math.round(flags[kFLAGS.ETNA_AFFECTION]) + "%\n";
            _loc1_ += this.getNPCLevel("Etna",36,0,17,6,flags[kFLAGS.ETNA_LVL_UP]);
         }
         if(flags[kFLAGS.ELECTRA_AFFECTION] > 0)
         {
            _loc1_ += "<b>Electra Affection:</b> " + Math.round(flags[kFLAGS.ELECTRA_AFFECTION]) + "%\n";
            if(flags[kFLAGS.ELECTRA_LVL_UP] == 18)
            {
               _loc1_ += "<b>Electra lvl:</b> 138 (current max lvl)\n";
            }
            else if(flags[kFLAGS.ELECTRA_LVL_UP] < 2)
            {
               _loc1_ += "<b>Electra lvl:</b> 30\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Electra",36,2,18,6,flags[kFLAGS.ELECTRA_LVL_UP]);
            }
         }
         if(SceneLib.emberScene.emberAffection() > 0)
         {
            _loc1_ += "<b>Ember Affection:</b> " + Math.round(SceneLib.emberScene.emberAffection()) + "%\n";
            _loc1_ += this.getNPCLevel("Ember",38,0,17,6,flags[kFLAGS.EMBER_LVL_UP]);
         }
         if(flags[kFLAGS.THE_TRENCH_ENTERED] > 14)
         {
            _loc1_ += "<b>Grayda Affection:</b> " + Math.round(flags[kFLAGS.GRAYDA_AFFECTION]) + "%\n";
            _loc1_ += "<b>Days since last Bathing w/ Grayda:</b> " + Math.round(flags[kFLAGS.GRAYDA_BATHING]) + "\n";
         }
         if(SceneLib.helFollower.helAffection() > 0)
         {
            _loc1_ += "<b>Helia Affection:</b> " + Math.round(SceneLib.helFollower.helAffection()) + "%\n";
         }
         if(SceneLib.helFollower.helAffection() >= 100)
         {
            _loc1_ += "<b>Helia Bonus Points:</b> " + Math.round(flags[kFLAGS.HEL_BONUS_POINTS]) + "\n";
         }
         if(flags[kFLAGS.ISABELLA_AFFECTION] > 0)
         {
            _loc1_ += "<b>Isabella Affection:</b> ";
            if(!SceneLib.isabellaFollowerScene.isabellaFollower())
            {
               _loc1_ += Math.round(flags[kFLAGS.ISABELLA_AFFECTION]) + "%\n";
            }
            else
            {
               _loc1_ += "100%\n";
            }
            if(flags[kFLAGS.ISABELLA_LVL_UP] == 16)
            {
               _loc1_ += "<b>Isabella lvl:</b> 128 (current max lvl)\n";
            }
            else if(flags[kFLAGS.ISABELLA_LVL_UP] < 1)
            {
               _loc1_ += "<b>Isabella lvl:</b> 32\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Isabella",32,0,16,6,flags[kFLAGS.ISABELLA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.JOJO_BIMBO_STATE] == 3)
         {
            _loc1_ += "<b>Joy\'s Intelligence:</b> " + flags[kFLAGS.JOY_INTELLIGENCE];
            if(flags[kFLAGS.JOY_INTELLIGENCE] >= 50)
            {
               _loc1_ += " (MAX)";
            }
            _loc1_ += "\n";
         }
         if(flags[kFLAGS.TIMES_TRAINED_WITH_JOJO] > 0)
         {
            _loc1_ += "<b>Training sessions with Jojo:</b> " + flags[kFLAGS.TIMES_TRAINED_WITH_JOJO] + "\n";
         }
         if(flags[kFLAGS.KATHERINE_UNLOCKED] >= 4)
         {
            _loc1_ += "<b>Katherine Submissiveness:</b> " + SceneLib.telAdre.katherine.submissiveness() + "\n";
         }
         if(player.hasStatusEffect(StatusEffects.Kelt) && flags[kFLAGS.KELT_BREAK_LEVEL] == 0 && flags[kFLAGS.KELT_KILLED] == 0)
         {
            if(player.statusEffectv2(StatusEffects.Kelt) >= 130)
            {
               _loc1_ += "<b>Submissiveness To Kelt:</b> " + 100 + "%\n";
            }
            else
            {
               _loc1_ += "<b>Submissiveness To Kelt:</b> " + Math.round(player.statusEffectv2(StatusEffects.Kelt) / 130 * 100) + "%\n";
            }
         }
         if(flags[kFLAGS.ANEMONE_KID] > 0)
         {
            _loc1_ += "<b>Kid A\'s Confidence:</b> " + SceneLib.kidAScene.kidAXP() + "%\n";
         }
         if(flags[kFLAGS.KIHA_AFFECTION_LEVEL] == 2)
         {
            if(SceneLib.kihaFollower.followerKiha())
            {
               _loc1_ += "<b>Kiha Affection:</b> " + 100 + "%\n";
            }
            else
            {
               _loc1_ += "<b>Kiha Affection:</b> " + Math.round(flags[kFLAGS.KIHA_AFFECTION]) + "%\n";
            }
            if(flags[kFLAGS.KIHA_LVL_UP] == 13)
            {
               _loc1_ += "<b>Kiha lvl:</b> 99 (current max lvl)\n";
            }
            else if(flags[kFLAGS.KIHA_LVL_UP] < 1)
            {
               _loc1_ += "<b>Kiha lvl:</b> 21\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Kiha",39,0,17,6,flags[kFLAGS.KIHA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.KINDRA_FOLLOWER] > 0)
         {
            _loc1_ += "<b>Kindra Affection:</b> " + Math.round(flags[kFLAGS.KINDRA_AFFECTION]) + "%\n";
         }
         if(flags[kFLAGS.KINDRA_AFFECTION] >= 5)
         {
            if(flags[kFLAGS.KINDRA_LVL_UP] == 15)
            {
               _loc1_ += "<b>Kindra lvl:</b> 99 (current max lvl)\n";
            }
            else if(flags[kFLAGS.KINDRA_LVL_UP] < 7)
            {
               _loc1_ += "<b>Kindra lvl:</b> 45\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Kindra",45,6,15,6,flags[kFLAGS.KINDRA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.LILY_LVL_UP] > 0)
         {
            _loc1_ += "<b>Lily Affection:</b> " + LilyFollower.LilyAffectionMeter + "%\n";
            _loc1_ += "<b>Lily Submissiveness:</b> " + LilyFollower.LilySubmissivenessMeter + "%\n";
            if(flags[kFLAGS.LILY_LVL_UP] == 19)
            {
               _loc1_ += "<b>Lily lvl:</b> 130 (current max lvl)\n";
            }
            else if(flags[kFLAGS.LILY_LVL_UP] < 2)
            {
               _loc1_ += "<b>Lily lvl:</b> 22\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Lily",28,2,19,6,flags[kFLAGS.LILY_LVL_UP]);
            }
         }
         if(flags[kFLAGS.LOTTIE_TIMES_ENCOUNTERED] > 0)
         {
            _loc1_ += "<b>Lottie\'s Encouragement:</b> " + SceneLib.telAdre.lottie.lottieMorale() + " (higher is better)\n" + "<b>Lottie\'s Figure:</b> " + SceneLib.telAdre.lottie.lottieTone() + " (higher is better)\n";
         }
         if(SceneLib.mountain.salon.lynnetteApproval() != 0)
         {
            _loc1_ += "<b>Lynnette\'s Approval:</b> " + SceneLib.mountain.salon.lynnetteApproval() + "\n";
         }
         if(flags[kFLAGS.LUNA_FOLLOWER] > 3)
         {
            _loc1_ += "<b>Luna Affection:</b> " + Math.round(flags[kFLAGS.LUNA_AFFECTION]) + "%\n";
            _loc1_ += "<b>Luna Jealousy:</b> " + Math.round(flags[kFLAGS.LUNA_JEALOUSY]) + "%\n";
            if(flags[kFLAGS.LUNA_LVL_UP] == 20)
            {
               _loc1_ += "<b>Luna lvl:</b> 129 (current max lvl)\n";
            }
            else if(flags[kFLAGS.LUNA_LVL_UP] == 0)
            {
               _loc1_ += "<b>Luna lvl:</b> 9\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Luna",9,0,22,6,flags[kFLAGS.LUNA_LVL_UP]);
            }
         }
         if(player.hasStatusEffect(StatusEffects.Marble))
         {
            _loc1_ += "<b>Marble Affection:</b> " + Math.round(player.statusEffectv1(StatusEffects.Marble)) + "%\n";
         }
         if(flags[kFLAGS.NADIA_LVL_UP] > 0)
         {
            if(flags[kFLAGS.NADIA_FOLLOWER] == 3 || flags[kFLAGS.NADIA_FOLLOWER] == 4)
            {
               _loc1_ += "<b>Nadia Progress:</b>: LOCKED (you\'ve taken her virginity)\n";
            }
            else if(flags[kFLAGS.NADIA_FOLLOWER] < 6)
            {
               _loc1_ += "<b>Nadia Progress:</b> " + Math.round(flags[kFLAGS.NADIA_LVL_UP] / 8 * 100) + "%\n";
            }
            else
            {
               _loc1_ += "<b>Nadia Progress:</b> LOVER\n";
            }
            if(flags[kFLAGS.NADIA_LVL_UP] == 16)
            {
               _loc1_ += "<b>Nadia lvl:</b> 75\n";
            }
            if(flags[kFLAGS.NADIA_LVL_UP] == 15)
            {
               _loc1_ += "<b>Nadia lvl:</b> 69 (current max lvl)\n";
            }
            else if(flags[kFLAGS.NADIA_LVL_UP] < 1)
            {
               _loc1_ += "<b>Nadia lvl:</b> 3\n";
            }
            else if(flags[kFLAGS.NADIA_LVL_UP] < 9)
            {
               _loc1_ += this.getNPCLevel("Nadia",3,0,8,3,flags[kFLAGS.NADIA_LVL_UP]);
            }
            else
            {
               _loc1_ += this.getNPCLevel("Nadia",33,9,15,6,flags[kFLAGS.NADIA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.NEISA_FOLLOWER] >= 7)
         {
            if(flags[kFLAGS.NEISA_AFFECTION] > 50)
            {
               _loc1_ += "<b>Neisa Affection:</b> " + (flags[kFLAGS.NEISA_AFFECTION] - 50) + "%\n";
            }
            if(flags[kFLAGS.NEISA_AFFECTION] <= 50)
            {
               _loc1_ += "<b>Neisa Loyalty:</b> " + Math.round(flags[kFLAGS.NEISA_AFFECTION]) * 2 + "%\n";
            }
            else
            {
               _loc1_ += "<b>Neisa Loyalty:</b> 100%\n";
            }
            if(flags[kFLAGS.NEISA_FOLLOWER] >= 14)
            {
               _loc1_ += "<b>Days that passed since last paycheck for Neisa:</b> " + (Math.round(flags[kFLAGS.NEISA_FOLLOWER]) - 7) + " days (If you not pay before 10th day she would leave)\n";
            }
            else
            {
               _loc1_ += "<b>Days that passed since last paycheck for Neisa:</b> " + (Math.round(flags[kFLAGS.NEISA_FOLLOWER]) - 7) + " days\n";
            }
            if(flags[kFLAGS.NEISA_LVL_UP] == 24)
            {
               _loc1_ += "<b>Neisa lvl:</b> 141 (current max lvl)\n";
            }
            else if(flags[kFLAGS.NEISA_LVL_UP] == 1)
            {
               _loc1_ += "<b>Neisa lvl:</b> 3\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Neisa",3,1,24,6,flags[kFLAGS.NEISA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.OWCAS_ATTITUDE] > 0)
         {
            _loc1_ += "<b>Owca\'s Attitude:</b> " + flags[kFLAGS.OWCAS_ATTITUDE] + "\n";
         }
         if(SceneLib.telAdre.pablo.pabloAffection() > 0)
         {
            _loc1_ += "<b>Pablo\'s Affection:</b> " + flags[kFLAGS.PABLO_AFFECTION] + "%\n";
         }
         if(SceneLib.telAdre.rubi.rubiAffection() > 0)
         {
            _loc1_ += "<b>Rubi\'s Affection:</b> " + Math.round(SceneLib.telAdre.rubi.rubiAffection()) + "%\n" + "<b>Rubi\'s Orifice Capacity:</b> " + Math.round(SceneLib.telAdre.rubi.rubiCapacity()) + "%\n";
         }
         if(flags[kFLAGS.SAMIRAH_AFFECTION] > 0)
         {
            _loc1_ += "<b>Samirah Affection:</b> " + Math.round(flags[kFLAGS.SAMIRAH_AFFECTION]) + "%\n";
         }
         if(flags[kFLAGS.SAPPHIRE_AFFECTION] > 0)
         {
            _loc1_ += "<b>Sapphire Affection:</b> " + Math.round(flags[kFLAGS.SAPPHIRE_AFFECTION]) + "%\n";
         }
         if(flags[kFLAGS.SHEILA_XP] != 0)
         {
            _loc1_ += "<b>[sheilaname]\'s Corruption:</b> " + SceneLib.sheilaScene.sheilaCorruption();
            if(SceneLib.sheilaScene.sheilaCorruption() > 100)
            {
               _loc1_ += " (Yes, it can go above 100)";
            }
            _loc1_ += "\n";
         }
         if(flags[kFLAGS.STELLA_FOLLOWER] >= 1)
         {
            if(flags[kFLAGS.STELLA_LVL_UP] == 1)
            {
               _loc1_ += "<b>Stella lvl:</b> ?? (current max lvl)\n";
            }
         }
         if(flags[kFLAGS.SYTHRIL_FOLLOWER] >= 1)
         {
            if(flags[kFLAGS.SYTHRIL_LVL_UP] == 8)
            {
               _loc1_ += "<b>Sythril lvl:</b> 72\n";
            }
            else if(flags[kFLAGS.SYTHRIL_LVL_UP] == 7)
            {
               _loc1_ += "<b>Sythril lvl:</b> 66 (current max lvl)\n";
            }
            else if(flags[kFLAGS.SYTHRIL_LVL_UP] == 1)
            {
               _loc1_ += "<b>Sythril lvl:</b> 30\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Sythril",30,1,8,6,flags[kFLAGS.SYTHRIL_LVL_UP]);
            }
         }
         if(flags[kFLAGS.TED_WRATH] > 5)
         {
            if(flags[kFLAGS.TED_LVL_UP] >= 3)
            {
               _loc1_ += "<b>Ted Wrath:</b> " + Math.round(flags[kFLAGS.TED_WRATH]) + "%\n";
            }
            else
            {
               _loc1_ += "<b>Dragon-boy Wrath:</b> " + Math.round(flags[kFLAGS.TED_WRATH]) + "%\n";
            }
            if(flags[kFLAGS.TED_LVL_UP] == 2)
            {
               _loc1_ += "<b>Dragon-boy lvl:</b> 21 (current max lvl)\n";
            }
            else if(flags[kFLAGS.TED_LVL_UP] == 1)
            {
               _loc1_ += "<b>Dragon-boy lvl:</b> 15\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Ted",15,1,2,6,flags[kFLAGS.TED_LVL_UP]);
            }
         }
         if(SceneLib.valeria.valeriaFluidsEnabled())
         {
            _loc1_ += "<b>Valeria\'s Fluid:</b> " + flags[kFLAGS.VALERIA_FLUIDS] + "%\n";
         }
         if(TyrantiaFollower.TyrantiaFollowerStage > 0)
         {
            _loc1_ += "<b>Tyrantia Affection:</b> " + TyrantiaFollower.TyrantiaAffectionMeter + "%\n";
            if(TyrantiaFollower.TyrantiaTrainingSessions >= 1)
            {
               _loc1_ += "<b>Training sessions with Tyrantia:</b> " + TyrantiaFollower.TyrantiaTrainingSessions + " / 40\n";
            }
            if(flags[kFLAGS.TYRANTIA_LVL_UP] == 15)
            {
               _loc1_ += "<b>Tyrantia lvl:</b> 142 (current max lvl)\n";
            }
            if(flags[kFLAGS.TYRANTIA_LVL_UP] == 14)
            {
               _loc1_ += "<b>Tyrantia lvl:</b> 136\n";
            }
            if(flags[kFLAGS.TYRANTIA_LVL_UP] == 13)
            {
               _loc1_ += "<b>Tyrantia lvl:</b> 130\n";
            }
            if(flags[kFLAGS.TYRANTIA_LVL_UP] < 2)
            {
               _loc1_ += "<b>Tyrantia lvl:</b> 58\n";
            }
            else
            {
               _loc1_ += this.getNPCLevel("Tyrantia",64,2,15,6,flags[kFLAGS.TYRANTIA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.URTA_COMFORTABLE_WITH_OWN_BODY] != 0)
         {
            if(SceneLib.urta.urtaLove())
            {
               if(flags[kFLAGS.URTA_QUEST_STATUS] == 0)
               {
                  _loc1_ += "<b>Urta Status:</b> Lover\n";
               }
               else if(flags[kFLAGS.URTA_QUEST_STATUS] == 1)
               {
                  _loc1_ += "<b>Urta Status:</b>" + " [font-green]Lover+[/font]\n";
               }
               else if(flags[kFLAGS.URTA_QUEST_STATUS] == -1)
               {
                  _loc1_ += "<b>Urta Status:</b> [font-dred]Gone[/font]\n";
               }
            }
            else if(flags[kFLAGS.URTA_COMFORTABLE_WITH_OWN_BODY] == -1)
            {
               _loc1_ += "<b>Urta Status:</b> Ashamed\n";
            }
            else if(flags[kFLAGS.URTA_PC_AFFECTION_COUNTER] < 30)
            {
               _loc1_ += "<b>Urta\'s Affection:</b> " + Math.round(flags[kFLAGS.URTA_PC_AFFECTION_COUNTER] * 10 / 3) + "%\n";
            }
            else
            {
               _loc1_ += "<b>Urta Status:</b> Ready To Confess Love\n";
            }
         }
         if(flags[kFLAGS.ZENJI_PROGRESS] > 0)
         {
            _loc1_ += "<b>Zenji\'s perspective on player:</b> " + Math.round(flags[kFLAGS.ZENJI_PERSPECTIVE_ON_PLAYER]) + "%\n";
            if(flags[kFLAGS.ZENJI_PROGRESS] == 8 || flags[kFLAGS.ZENJI_PROGRESS] == 9)
            {
               _loc1_ += "<b>Zenji status:</b> Follower\n";
               _loc1_ += "<b>Zenji lvl:</b> ";
               if(player.level > 24)
               {
                  _loc1_ += "" + player.level + "";
               }
               else
               {
                  _loc1_ += "25";
               }
               _loc1_ += "\n";
            }
            if(ZenjiScenes.isLover())
            {
               _loc1_ += "<b>Zenji status:</b> Lover\n";
               _loc1_ += "<b>Zenji Cum Production:</b> " + addComma(Math.round(1300 + player.statusEffectv2(StatusEffects.ZenjiModificationsList))) + "mL\n";
               if(ZenjiScenes.Z1stKid != "")
               {
                  _loc1_ += "<b>Zenji Firstborn (Male) Name:</b> " + ZenjiScenes.Z1stKid + "\n";
               }
               if(ZenjiScenes.Z2ndKid != "")
               {
                  _loc1_ += "<b>Zenji Secondborn (Female) Name:</b> " + ZenjiScenes.Z2ndKid + "\n";
               }
            }
         }
         if(_loc1_ != "")
         {
            outputText("\n<b><u>Interpersonal Stats</u></b>\n" + _loc1_);
         }
         var _loc2_:String = "";
         if(EvangelineFollower.EvangelineAffectionMeter > 2)
         {
            if(flags[kFLAGS.EVANGELINE_LVL_UP] == 6)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 24 (current max lvl)\n";
            }
            if(flags[kFLAGS.EVANGELINE_LVL_UP] == 5)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 16\n";
            }
            if(flags[kFLAGS.EVANGELINE_LVL_UP] == 4)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 12\n";
            }
            if(flags[kFLAGS.EVANGELINE_LVL_UP] == 3)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 9\n";
            }
            if(flags[kFLAGS.EVANGELINE_LVL_UP] == 2)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 6\n";
            }
            if(flags[kFLAGS.EVANGELINE_LVL_UP] < 2)
            {
               _loc2_ += "<b>Evangeline lvl:</b> 3\n";
            }
            _loc2_ += "<b>Evangeline Affection:</b> " + Math.round(EvangelineFollower.EvangelineAffectionMeter) + "%\n";
         }
         if(EvangelineFollower.EvangelineAffectionMeter >= 5)
         {
            _loc7_ = Number(flags[kFLAGS.EVANGELINE_SPELLS_CASTED]);
            _loc2_ += "<b>Gems Purse:</b> " + EvangelineFollower.EvangelineGemsPurse + " gems\n";
            _loc2_ += "<b>Spells Casted:</b> " + _loc7_ + "\n";
            if(_loc7_ >= 0)
            {
               if(_loc7_ >= 310)
               {
                  _loc2_ += "<b>Spells Cost:</b> 50%\n";
               }
               else if(_loc7_ >= 150)
               {
                  _loc2_ += "<b>Spells Cost:</b> 60%\n";
               }
               else if(_loc7_ >= 70)
               {
                  _loc2_ += "<b>Spells Cost:</b> 70%\n";
               }
               else if(_loc7_ >= 30)
               {
                  _loc2_ += "<b>Spells Cost:</b> 80%\n";
               }
               else if(_loc7_ >= 10)
               {
                  _loc2_ += "<b>Spells Cost:</b> 90%\n";
               }
               else
               {
                  _loc2_ += "<b>Spells Cost:</b> 100%\n";
               }
            }
         }
         if(_loc2_ != "")
         {
            outputText("\n<b><u>Evangeline Stats</u></b>\n" + _loc2_);
         }
         var _loc3_:String = "";
         if(flags[kFLAGS.TIFA_FOLLOWER] > 5)
         {
            _loc3_ += "<b>Tifa Affection:</b> " + Math.round(flags[kFLAGS.TIFA_AFFECTION]) + "%\n";
         }
         if(SceneLib.tifaHive.HiveComplete)
         {
            _loc3_ += "<b>Tifa\'s hive population\':</b> " + SceneLib.tifaHive.BeesHatched + "\n";
         }
         if(_loc3_ != "")
         {
            outputText("\n<b><u>Tifa Stats</u></b>\n" + _loc3_);
         }
         var _loc4_:String = "";
         if(_loc4_ != "")
         {
            outputText("\n<b><u>RyuBi Stats</u></b>\n" + _loc4_);
         }
         var _loc5_:String = "";
         if(flags[kFLAGS.GALIA_LVL_UP] >= 1)
         {
            if(flags[kFLAGS.GALIA_LVL_UP] == 4)
            {
               _loc5_ += "<b>Galia lvl:</b> 19 (current max lvl)\n";
            }
            else if(flags[kFLAGS.GALIA_LVL_UP] < 2)
            {
               _loc5_ += "<b>Galia lvl:</b> 1\n";
            }
            else
            {
               _loc5_ += this.getNPCLevel("Galia",7,2,4,6,flags[kFLAGS.GALIA_LVL_UP]);
            }
            _loc5_ += "<b>Galia Affection:</b> " + flags[kFLAGS.GALIA_AFFECTION] + "%\n";
         }
         if(_loc5_ != "")
         {
            outputText("\n<b><u>Galia Stats</u></b>\n" + _loc5_);
         }
         var _loc6_:String = "";
         if(flags[kFLAGS.AKBAL_LVL_UP] == 11)
         {
            _loc6_ += "<b>Akbal lvl:</b> 98 (current max lvl he can reach)\n";
         }
         else if(flags[kFLAGS.AKBAL_LVL_UP] < 1)
         {
            _loc6_ += "<b>Akbal lvl:</b> 32\n";
         }
         else
         {
            _loc6_ += this.getNPCLevel("Akbal",20,0,13,6,flags[kFLAGS.AKBAL_LVL_UP]);
         }
         if(flags[kFLAGS.IZUMI_LVL_UP] == 9)
         {
            _loc6_ += "<b>Izumi lvl:</b> 127 (current max lvl she can reach)\n";
         }
         else if(flags[kFLAGS.IZUMI_LVL_UP] < 1)
         {
            _loc6_ += "<b>Izumi lvl:</b> 63\n";
         }
         else
         {
            _loc6_ += this.getNPCLevel("Izumi",63,0,9,6,flags[kFLAGS.IZUMI_LVL_UP]);
         }
         if(flags[kFLAGS.MET_KITSUNES] == 6)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 67 (current max lvl they can reach)\n";
         }
         if(flags[kFLAGS.MET_KITSUNES] == 5)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 61\n";
         }
         if(flags[kFLAGS.MET_KITSUNES] == 4)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 55\n";
         }
         if(flags[kFLAGS.MET_KITSUNES] == 3)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 49\n";
         }
         if(flags[kFLAGS.MET_KITSUNES] == 2)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 43\n";
         }
         if(flags[kFLAGS.MET_KITSUNES] < 2)
         {
            _loc6_ += "<b>Kitsune sisters lvl:</b> 37\n";
         }
         if(flags[kFLAGS.MINERVA_LVL_UP] == 10)
         {
            _loc6_ += "<b>Minerva lvl:</b> 123 (current max lvl she can reach)\n";
         }
         else if(flags[kFLAGS.MINERVA_LVL_UP] < 1)
         {
            _loc6_ += "<b>Minerva lvl:</b> 63\n";
         }
         else
         {
            _loc6_ += this.getNPCLevel("Minerva",63,0,10,6,flags[kFLAGS.MINERVA_LVL_UP]);
         }
         if(flags[kFLAGS.PRISCILLA_TALK_COUNTER] >= 1)
         {
            if(flags[kFLAGS.PRISCILLA_LVL_UP] == 11)
            {
               _loc6_ += "<b>Priscilla lvl:</b> 98 (current max lvl she can reach)\n";
            }
            else if(flags[kFLAGS.PRISCILLA_LVL_UP] < 1)
            {
               _loc6_ += "<b>Priscilla lvl:</b> 32\n";
            }
            else
            {
               _loc6_ += this.getNPCLevel("Priscilla",32,0,11,6,flags[kFLAGS.PRISCILLA_LVL_UP]);
            }
         }
         if(flags[kFLAGS.TAMANI_LVL_UP] == 15)
         {
            _loc6_ += "<b>Tamani lvl:</b> 98 (current max lvl she can reach)\n";
         }
         else if(flags[kFLAGS.TAMANI_LVL_UP] < 1)
         {
            _loc6_ += "<b>Tamani lvl:</b> 8\n";
         }
         else
         {
            _loc6_ += this.getNPCLevel("Tamani",8,0,15,6,flags[kFLAGS.TAMANI_LVL_UP]);
         }
         if(flags[kFLAGS.TAMANI_DAUGHTERS_LVL_UP] < 1)
         {
            _loc6_ += "<b>Tamani\'s daughters lvl:</b> " + Math.round(8 + flags[kFLAGS.TAMANI_DAUGHTERS_LVL_UP]) + "\n";
         }
         if(flags[kFLAGS.MINO_SONS_LVL_UP] < 1)
         {
            if(flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] < 20)
            {
               _loc6_ += "<b>Minotaur Gang lvl:</b> ";
            }
            else
            {
               _loc6_ += "<b>Minotaur Tribe lvl:</b> ";
            }
            if(flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] >= 3)
            {
               _loc6_ += "" + Math.round(16 + flags[kFLAGS.MINO_SONS_LVL_UP] + flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] - 3) + "\n";
            }
            else
            {
               _loc6_ += "27\n";
            }
         }
         if(_loc6_ != "")
         {
            outputText("\n<b><u>Outside camp NPC\'s Stats</u></b>\n" + _loc6_);
         }
         this.statsMenu(7);
      }
      
      private function getNPCLevel(param1:String, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number) : String
      {
         return "<b>" + param1 + " lvl:</b> " + (param2 + param5 * (param6 - param3)) + (param6 == param4 ? " (MAX)\n" : "\n");
      }
      
      public function displayStatsChildren() : void
      {
         var _loc7_:int = 0;
         spriteSelect(null);
         clearOutput();
         displayHeader("Children Stats");
         var _loc1_:String = "";
         if(player.isPregnant())
         {
            if(player.pregnancyIncubation > 0)
            {
               _loc1_ += "<b>Player: </b>" + player.pregnancyTypeText + "\n";
            }
            if(player.pregnancy2Incubation > 0)
            {
               _loc1_ += "<b>Player 2: </b>" + player.pregnancy2TypeText + "\n";
            }
         }
         if(player.isButtPregnant())
         {
            _loc1_ += "<b>Player incubation: </b>" + player.buttPregnancyTypeText + "\n";
         }
         if(SceneLib.amilyScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Amily</b>\n";
         }
         if(SceneLib.amilyScene.pregnancy.isButtPregnant)
         {
            _loc1_ += "<b>Amily incubation</b>\n";
         }
         if(SceneLib.ayaneFollower.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Ayane</b>\n";
         }
         if(SceneLib.arianScene.arianFollower())
         {
            if(SceneLib.arianScene.pregnancy.isPregnant)
            {
               _loc1_ += "<b>Arian</b>\n";
            }
            if(player.hasStatusEffect(StatusEffects.ArianEggTimer))
            {
               _loc1_ += "<b>Arian (Eggs)</b>\n";
            }
            if(flags[kFLAGS.ARIAN_EGG_COUNTER] > 0 && flags[kFLAGS.ARIAN_VAGINA] > 0)
            {
               _loc1_ += "<b>Arian hours to lay eggs: </b>" + (24 - flags[kFLAGS.ARIAN_EGG_COUNTER]) + "\n";
            }
         }
         if(DriderTown.BelisaPregnancy > 0)
         {
            _loc1_ += "<b>Belisa</b>\n";
         }
         if(DriderTown.BelisaKidsEggs > 0 || DriderTown.BelisaKidsEggs1 > 0 || DriderTown.BelisaKidsEggs2 > 0)
         {
            _loc1_ += "<b>Belisa eggs: </b>" + (DriderTown.BelisaKidsEggs + DriderTown.BelisaKidsEggs1 + DriderTown.BelisaKidsEggs2) + "\n";
         }
         if(SceneLib.chichiScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Chi Chi</b> \n";
         }
         if(SceneLib.nadiaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Nadia</b> \n";
         }
         if(flags[kFLAGS.FEMOIT_EGGS] != 0)
         {
            _loc1_ += "<b>Benoit</b> \n";
         }
         if(SceneLib.telAdre.cotton.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Cotton</b> \n";
         }
         if(SceneLib.telAdre.edryn.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Edryn</b> \n";
         }
         if(SceneLib.emberScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Ember</b> \n";
         }
         if(SceneLib.etnaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Etna</b> \n";
         }
         if(SceneLib.electraScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Electra</b> \n";
         }
         if(SceneLib.excelliaFollower.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Excellia</b> \n";
         }
         if(SceneLib.swamp.femaleSpiderMorphScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Female spider</b> \n";
         }
         if(SceneLib.helScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Helia</b> \n";
         }
         if(SceneLib.isabellaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Isabella</b> \n";
         }
         if(SceneLib.izmaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Izma</b> \n";
         }
         if(SceneLib.jojoScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Joy</b> \n";
         }
         if(SceneLib.farm.kelly.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Kelly</b> \n";
         }
         if(SceneLib.kihaFollower.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Kiha</b> \n";
         }
         if(DriderTown.LilyKidsPCPregnancy > 0)
         {
            _loc1_ += "<b>Lily</b>\n";
         }
         if(DriderTown.LilyKidsIzmaPregnancy > 0)
         {
            _loc1_ += "<b>Lily & Izma</b>\n";
         }
         if(DriderTown.LilyKidsSidonePregnancy > 0)
         {
            _loc1_ += "<b>Lily & Sidone</b>\n";
         }
         if(DriderTown.LilyKidsPCEggs > 0 || DriderTown.LilyKidsPCEggs1 > 0 || DriderTown.LilyKidsPCEggs2 > 0)
         {
            _loc1_ += "<b>Lily eggs: </b>" + (DriderTown.LilyKidsPCEggs + DriderTown.LilyKidsPCEggs1 + DriderTown.LilyKidsPCEggs2) + "\n";
         }
         if(SceneLib.loppe.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Loppe</b>\n";
         }
         if(SceneLib.lunaFollower.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Luna</b> \n";
         }
         if(flags[kFLAGS.LYNNETTE_CARRYING_COUNT] != 0)
         {
            _loc1_ += "<b>Lynnette</b> \n";
         }
         if(SceneLib.marbleScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Marble</b>\n";
         }
         if(SceneLib.mountain.minervaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Minerva</b> \n";
         }
         if(SceneLib.mitziFollower.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Mitzi</b>\n";
         }
         if(SceneLib.phyllaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Phylla</b>\n";
         }
         if(flags[kFLAGS.PHYLLA_EGG_LAYING] == 1)
         {
            _loc1_ += "<b>Phylla eggs</b>\n";
         }
         if(SceneLib.desert.sandWitchScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>SandWitch incubating</b>\n";
         }
         if(SceneLib.sheilaScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Sheila</b>\n";
         }
         if(SceneLib.sophieScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Sophie</b>\n";
         }
         if(SceneLib.forest.tamaniScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Tamani</b>\n";
         }
         if(SceneLib.forest.tamaniDaughtersScene.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Tamani\'s Daughters</b>\n";
         }
         if(DriderTown.TyrantiaPregnancy > 0)
         {
            _loc1_ += "<b>Tyrantia</b>\n";
         }
         if(DriderTown.TyrantiaKidsEggs > 0 || DriderTown.TyrantiaKidsEggs1 > 0 || DriderTown.TyrantiaKidsEggs2 > 0)
         {
            _loc1_ += "<b>Tyrantia eggs: </b>" + (DriderTown.TyrantiaKidsEggs + DriderTown.TyrantiaKidsEggs1 + DriderTown.TyrantiaKidsEggs2) + "\n";
         }
         if(SceneLib.urta.pregnancy.isPregnant)
         {
            _loc1_ += "<b>Urta</b>\n";
         }
         if(SceneLib.urta.pregnancy.isButtPregnant)
         {
            _loc1_ += "<b>Urta incubating</b>\n";
         }
         outputText("\n<b><u>Active pregnancies</u></b>\n" + _loc1_);
         var _loc2_:String = "";
         if(player.statusEffectv1(StatusEffects.Birthed) > 0)
         {
            _loc2_ += "<b>Times Given Birth:</b> " + player.statusEffectv1(StatusEffects.Birthed) + "\n";
         }
         if(flags[kFLAGS.PC_GOBLIN_DAUGHTERS] > 0)
         {
            _loc2_ += "<b>[name] goblin daughters:</b> " + flags[kFLAGS.PC_GOBLIN_DAUGHTERS] + "\n";
         }
         if(flags[kFLAGS.ELDEST_GOBLIN_DAUGHTER] != "")
         {
            _loc2_ += "<b>Eldest goblin name:</b> " + flags[kFLAGS.ELDEST_GOBLIN_DAUGHTER] + "\n";
         }
         if(flags[kFLAGS.FROG_KIDS] > 0)
         {
            _loc2_ += "<b>[name] frog tadpoles:</b> " + flags[kFLAGS.FROG_KIDS] + "\n";
         }
         if(flags[kFLAGS.AMILY_MET] > 0)
         {
            _loc2_ += "<b>Litters With Amily:</b> " + (flags[kFLAGS.AMILY_BIRTH_TOTAL] + flags[kFLAGS.PC_TIMES_BIRTHED_AMILYKIDS]) + "\n";
         }
         if(ArianScene.ArianSonsNum > 0)
         {
            _loc2_ += "<b>Children With Arian (Males):</b> " + ArianScene.ArianSonsNum + "\n";
         }
         if(ArianScene.ArianDaughtersNum > 0)
         {
            _loc2_ += "<b>Children With Arian (Females):</b> " + ArianScene.ArianDaughtersNum + "\n";
         }
         if(ArianScene.ArianTotalKidsNum > 0)
         {
            _loc2_ += "<b>Total Children With Arian:</b> " + ArianScene.ArianTotalKidsNum + "\n";
         }
         if(flags[kFLAGS.AYANE_CHILDREN_MALES] > 0)
         {
            _loc2_ += "<b>Ayane Offspring (Males):</b> " + flags[kFLAGS.AYANE_CHILDREN_MALES] + "\n";
         }
         if(flags[kFLAGS.AYANE_CHILDREN_FEMALES] > 0)
         {
            _loc2_ += "<b>Ayane Offspring (Females):</b> " + flags[kFLAGS.AYANE_CHILDREN_FEMALES] + "\n";
         }
         if(flags[kFLAGS.AYANE_CHILDREN_HERMS] > 0)
         {
            _loc2_ += "<b>Ayane Offspring (Herms):</b> " + flags[kFLAGS.AYANE_CHILDREN_HERMS] + "\n";
         }
         if(flags[kFLAGS.BEHEMOTH_CHILDREN] > 0)
         {
            _loc2_ += "<b>Children With Behemoth:</b> " + flags[kFLAGS.BEHEMOTH_CHILDREN] + "\n";
         }
         if(DriderTown.BelisaKids > 0)
         {
            _loc2_ += "<b>Drider Children With Belisa:</b> " + DriderTown.BelisaKids + "\n";
         }
         if(flags[kFLAGS.BENOIT_EGGS] > 0)
         {
            _loc2_ += "<b>Benoit Eggs Laid:</b> " + flags[kFLAGS.BENOIT_EGGS] + "\n";
         }
         if(flags[kFLAGS.FEMOIT_EGGS_LAID] > 0)
         {
            _loc2_ += "<b>Benoite Eggs Produced:</b> " + flags[kFLAGS.FEMOIT_EGGS_LAID] + "\n";
         }
         if(SceneLib.midokaScene.MidokaAge > 0)
         {
            _loc2_ += "<b>Child With Chi Chi:</b> " + SceneLib.midokaScene.MidokaName + "\n";
         }
         if(flags[kFLAGS.COTTON_KID_COUNT] > 0)
         {
            _loc2_ += "<b>Children With Cotton:</b> " + flags[kFLAGS.COTTON_KID_COUNT] + "\n";
         }
         if(flags[kFLAGS.EDRYN_NUMBER_OF_KIDS] > 0)
         {
            _loc2_ += "<b>Children With Edryn:</b> " + flags[kFLAGS.EDRYN_NUMBER_OF_KIDS] + "\n";
         }
         if(ElectraFollower.ElectraDaughtersNum > 0)
         {
            _loc2_ += "<b>Electra Offsprings (Females):</b> " + ElectraFollower.ElectraDaughtersNum + "\n";
         }
         if(ElectraFollower.ElectraSonsNum > 0)
         {
            _loc2_ += "<b>Electra Offsprings (Males):</b> " + ElectraFollower.ElectraSonsNum + "\n";
         }
         if(ElectraFollower.ElectraHermKidsNum > 0)
         {
            _loc2_ += "<b>Electra Offsprings (Herms):</b> " + ElectraFollower.ElectraHermKidsNum + "\n";
         }
         if(ElectraFollower.ElectraTotalKidsNum > 0)
         {
            _loc2_ += "<b>Total Children With Electra:</b> " + ElectraFollower.ElectraTotalKidsNum + "\n";
         }
         if(flags[kFLAGS.EMBER_CHILDREN_MALES] > 0)
         {
            _loc2_ += "<b>Ember Offspring (Males):</b> " + flags[kFLAGS.EMBER_CHILDREN_MALES] + "\n";
         }
         if(flags[kFLAGS.EMBER_CHILDREN_FEMALES] > 0)
         {
            _loc2_ += "<b>Ember Offspring (Females):</b> " + flags[kFLAGS.EMBER_CHILDREN_FEMALES] + "\n";
         }
         if(flags[kFLAGS.EMBER_CHILDREN_HERMS] > 0)
         {
            _loc2_ += "<b>Ember Offspring (Herms):</b> " + flags[kFLAGS.EMBER_CHILDREN_HERMS] + "\n";
         }
         if(SceneLib.emberScene.emberChildren() > 0)
         {
            _loc2_ += "<b>Total Children With Ember:</b> " + SceneLib.emberScene.emberChildren() + "\n";
         }
         if(flags[kFLAGS.EMBER_EGGS] > 0)
         {
            _loc2_ += "<b>Ember Eggs Produced:</b> " + flags[kFLAGS.EMBER_EGGS] + "\n";
         }
         if(EtnaDaughterScene.EtnaDaughterAge > 0)
         {
            _loc2_ += "<b>Child With Etna:</b> " + EtnaDaughterScene.EtnaDaughterName + "\n";
         }
         if(flags[kFLAGS.EXCELLIA_MALE_KIDS] > 0)
         {
            _loc2_ += "<b>Excellia Offspring (Human Males):</b> " + flags[kFLAGS.EXCELLIA_MALE_KIDS] + "\n";
         }
         if(flags[kFLAGS.EXCELLIA_FEMALE_KIDS] > 0)
         {
            _loc2_ += "<b>Excellia Offspring (Human Females):</b> " + flags[kFLAGS.EXCELLIA_FEMALE_KIDS] + "\n";
         }
         if(flags[kFLAGS.EXCELLIA_MALE_COW_KIDS] > 0)
         {
            _loc2_ += "<b>Excellia Offspring (Cow-morph Males):</b> " + flags[kFLAGS.EXCELLIA_MALE_COW_KIDS] + "\n";
         }
         if(flags[kFLAGS.EXCELLIA_FEMALE_COW_KIDS] > 0)
         {
            _loc2_ += "<b>Excellia Offspring (Cow-morph Females):</b> " + flags[kFLAGS.EXCELLIA_FEMALE_COW_KIDS] + "\n";
         }
         if(SceneLib.excelliaFollower.totalExcelliaChildren() > 0)
         {
            _loc2_ += "<b>Total Children With Excellia:</b> " + SceneLib.excelliaFollower.totalExcelliaChildren() + "\n";
         }
         if(SceneLib.isabellaScene.totalIsabellaChildren() > 0)
         {
            if(SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_BOYS) > 0)
            {
               _loc2_ += "<b>Children With Isabella (Human, Males):</b> " + SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_BOYS) + "\n";
            }
            if(SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_GIRLS) > 0)
            {
               _loc2_ += "<b>Children With Isabella (Human, Females):</b> " + SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_GIRLS) + "\n";
            }
            if(SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_HERMS) > 0)
            {
               _loc2_ += "<b>Children With Isabella (Human, Herms):</b> " + SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_HUMAN_HERMS) + "\n";
            }
            if(SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_COWGIRLS) > 0)
            {
               _loc2_ += "<b>Children With Isabella (Cowgirl, Females):</b> " + SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_COWGIRLS) + "\n";
            }
            if(SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_COWFUTAS) > 0)
            {
               _loc2_ += "<b>Children With Isabella (Cowgirl, Herms):</b> " + SceneLib.isabellaScene.getIsabellaChildType(IsabellaScene.OFFSPRING_COWFUTAS) + "\n";
            }
            _loc2_ += "<b>Total Children With Isabella:</b> " + SceneLib.isabellaScene.totalIsabellaChildren() + "\n";
         }
         if(flags[kFLAGS.IZMA_CHILDREN_SHARKGIRLS] > 0)
         {
            _loc2_ += "<b>Children With Izma (Sharkgirls):</b> " + flags[kFLAGS.IZMA_CHILDREN_SHARKGIRLS] + "\n";
         }
         if(flags[kFLAGS.IZMA_CHILDREN_TIGERSHARKS] > 0)
         {
            _loc2_ += "<b>Children With Izma (Tigersharks):</b> " + flags[kFLAGS.IZMA_CHILDREN_TIGERSHARKS] + "\n";
         }
         if(flags[kFLAGS.IZMA_CHILDREN_SHARKGIRLS] > 0 && flags[kFLAGS.IZMA_CHILDREN_TIGERSHARKS] > 0)
         {
            _loc2_ += "<b>Total Children with Izma:</b> " + (flags[kFLAGS.IZMA_CHILDREN_SHARKGIRLS] + flags[kFLAGS.IZMA_CHILDREN_TIGERSHARKS]) + "\n";
         }
         if(SceneLib.joyScene.getTotalLitters() > 0)
         {
            _loc2_ += "<b>Litters With " + (flags[kFLAGS.JOJO_BIMBO_STATE] == 3 ? "Joy" : "Jojo") + ":</b> " + SceneLib.joyScene.getTotalLitters() + "\n";
         }
         if(flags[kFLAGS.KELLY_KIDS_MALE] > 0)
         {
            _loc2_ += "<b>Children With Kelly (Males):</b> " + flags[kFLAGS.KELLY_KIDS_MALE] + "\n";
         }
         if(flags[kFLAGS.KELLY_KIDS] - flags[kFLAGS.KELLY_KIDS_MALE] > 0)
         {
            _loc2_ += "<b>Children With Kelly (Females):</b> " + (flags[kFLAGS.KELLY_KIDS] - flags[kFLAGS.KELLY_KIDS_MALE]) + "\n";
         }
         if(flags[kFLAGS.KELLY_KIDS] > 0)
         {
            _loc2_ += "<b>Total Children With Kelly:</b> " + flags[kFLAGS.KELLY_KIDS] + "\n";
         }
         if(SceneLib.kihaFollower.pregnancy.isPregnant)
         {
            _loc2_ += "<b>Kiha\'s Pregnancy:</b> " + SceneLib.kihaFollower.pregnancy.incubation + "\n";
         }
         if(flags[kFLAGS.KIHA_CHILDREN_BOYS] > 0)
         {
            _loc2_ += "<b>Kiha Offspring (Males):</b> " + flags[kFLAGS.KIHA_CHILDREN_BOYS] + "\n";
         }
         if(flags[kFLAGS.KIHA_CHILDREN_GIRLS] > 0)
         {
            _loc2_ += "<b>Kiha Offspring (Females):</b> " + flags[kFLAGS.KIHA_CHILDREN_GIRLS] + "\n";
         }
         if(flags[kFLAGS.KIHA_CHILDREN_HERMS] > 0)
         {
            _loc2_ += "<b>Kiha Offspring (Herms):</b> " + flags[kFLAGS.KIHA_CHILDREN_HERMS] + "\n";
         }
         if(SceneLib.kihaFollower.totalKihaChildren() > 0)
         {
            _loc2_ += "<b>Total Children With Kiha:</b> " + SceneLib.kihaFollower.totalKihaChildren() + "\n";
         }
         if(flags[kFLAGS.LOPPE_KIDS] > 0)
         {
            _loc2_ += "<b>Loppe Children:</b> " + flags[kFLAGS.LOPPE_KIDS] + " of max " + flags[kFLAGS.LOPPE_KIDS_LIMIT] + "\n";
         }
         if(DriderTown.LilyKidsPC > 0)
         {
            _loc2_ += "<b>Drider Children With Lily:</b> " + DriderTown.LilyKidsPC + "\n";
         }
         if(LunaFollower.LunaSonsNum > 0)
         {
            _loc2_ += "<b>Children With Luna (Males):</b> " + LunaFollower.LunaSonsNum + "\n";
         }
         if(LunaFollower.LunaDaughtersNum > 0)
         {
            _loc2_ += "<b>Children With Luna (Females):</b> " + LunaFollower.LunaDaughtersNum + "\n";
         }
         if(LunaFollower.LunaHermKidsNum > 0)
         {
            _loc2_ += "<b>Children With Luna (Herms):</b> " + LunaFollower.LunaHermKidsNum + "\n";
         }
         if(LunaFollower.LunaTotalKidsNum > 0)
         {
            _loc2_ += "<b>Total Children With Luna:</b> " + LunaFollower.LunaTotalKidsNum + "\n";
         }
         if(SceneLib.mountain.salon.lynnetteApproval() != 0)
         {
            _loc2_ += "<b>Lynnette Children:</b> " + flags[kFLAGS.LYNNETTE_BABY_COUNT] + "\n";
         }
         if(flags[kFLAGS.MARBLE_KIDS] > 0)
         {
            _loc2_ += "<b>Children With Marble:</b> " + flags[kFLAGS.MARBLE_KIDS] + "\n";
         }
         if(flags[kFLAGS.MINERVA_CHILDREN] > 0)
         {
            _loc2_ += "<b>Children With Minerva:</b> " + flags[kFLAGS.MINERVA_CHILDREN] + "\n";
         }
         if(flags[kFLAGS.MITZI_DAUGHTERS] > 0)
         {
            _loc2_ += "<b>Mitzi Children:</b> " + flags[kFLAGS.MITZI_DAUGHTERS] + "\n";
         }
         if(NadiaFollower.NadiaSonsNum > 0)
         {
            _loc2_ += "<b>Children With Nadia (Males):</b> " + NadiaFollower.NadiaSonsNum + "\n";
         }
         if(NadiaFollower.NadiaDaughtersNum > 0)
         {
            _loc2_ += "<b>Children With Nadia (Females):</b> " + NadiaFollower.NadiaDaughtersNum + "\n";
         }
         if(NadiaFollower.NadiaHermKidsNum > 0)
         {
            _loc2_ += "<b>Children With Nadia (Herms):</b> " + NadiaFollower.NadiaHermKidsNum + "\n";
         }
         if(NadiaFollower.NadiaTotalKidsNum > 0)
         {
            _loc2_ += "<b>Total Children With Nadia:</b> " + NadiaFollower.NadiaTotalKidsNum + "\n";
         }
         if(flags[kFLAGS.ANT_KIDS] > 0)
         {
            _loc2_ += "<b>Ant Children With Phylla:</b> " + flags[kFLAGS.ANT_KIDS] + "\n";
         }
         if(flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT] > 0)
         {
            _loc2_ += "<b>Drider Children With Phylla:</b> " + flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT] + "\n";
         }
         if(flags[kFLAGS.ANT_KIDS] > 0 && flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT] > 0)
         {
            _loc2_ += "<b>Total Children With Phylla:</b> " + (flags[kFLAGS.ANT_KIDS] + flags[kFLAGS.PHYLLA_DRIDER_BABIES_COUNT]) + "\n";
         }
         if(flags[kFLAGS.SHEILA_JOEYS] > 0)
         {
            _loc2_ += "<b>Children With [sheilaname] (Joeys):</b> " + flags[kFLAGS.SHEILA_JOEYS] + "\n";
         }
         if(flags[kFLAGS.SHEILA_IMPS] > 0)
         {
            _loc2_ += "<b>Children With [sheilaname] (Imps):</b> " + flags[kFLAGS.SHEILA_IMPS] + "\n";
         }
         if(flags[kFLAGS.SHEILA_JOEYS] > 0 && flags[kFLAGS.SHEILA_IMPS] > 0)
         {
            _loc2_ += "<b>Total Children With [sheilaname]:</b> " + (flags[kFLAGS.SHEILA_JOEYS] + flags[kFLAGS.SHEILA_IMPS]) + "\n";
         }
         if(flags[kFLAGS.SOPHIE_ADULT_KID_COUNT] > 0 || flags[kFLAGS.SOPHIE_DAUGHTER_MATURITY_COUNTER] > 0)
         {
            _loc2_ += "<b>Children With Sophie:</b> ";
            _loc7_ = 0;
            if(flags[kFLAGS.SOPHIE_DAUGHTER_MATURITY_COUNTER] > 0)
            {
               _loc7_++;
            }
            _loc7_ += flags[kFLAGS.SOPHIE_ADULT_KID_COUNT];
            if(flags[kFLAGS.SOPHIE_CAMP_EGG_COUNTDOWN] > 0)
            {
               _loc7_++;
            }
            _loc2_ += _loc7_ + "\n";
         }
         if(flags[kFLAGS.SOPHIE_EGGS_LAID] > 0)
         {
            _loc2_ += "<b>Eggs Fertilized For Sophie:</b> " + (flags[kFLAGS.SOPHIE_EGGS_LAID] + _loc7_) + "\n";
         }
         if(flags[kFLAGS.TAMANI_NUMBER_OF_DAUGHTERS] > 0)
         {
            _loc2_ += "<b>Children With Tamani:</b> " + flags[kFLAGS.TAMANI_NUMBER_OF_DAUGHTERS] + " (after all forms of natural selection)\n";
         }
         if(flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] > 0)
         {
            _loc2_ += "<b>Minotaur Gang/Tribe size:</b> " + flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] + " (after all forms of natural selection)";
         }
         if(DriderTown.TyrantiaFemaleKids + DriderTown.TyrantiaMaleKids > 0)
         {
            _loc2_ += "<b>Drider Children With Tyrantia (total):</b> " + (DriderTown.TyrantiaFemaleKids + DriderTown.TyrantiaMaleKids) + "\n";
            _loc2_ += "<b>Drider Children With Tyrantia (females):</b> " + DriderTown.TyrantiaFemaleKids + "\n";
            _loc2_ += "<b>Drider Children With Tyrantia (males):</b> " + DriderTown.TyrantiaMaleKids + "\n";
         }
         if(SceneLib.urtaPregs.urtaKids() > 0)
         {
            _loc2_ += "<b>Children With Urta:</b> " + SceneLib.urtaPregs.urtaKids() + "\n";
         }
         if(flags[kFLAGS.ZENJI_KIDS] > 0)
         {
            _loc2_ += "<b>Kids with Zenji:</b> " + flags[kFLAGS.ZENJI_KIDS] + "\n";
         }
         if(flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] > 0)
         {
            _loc2_ += "<b>Number of Adult Minotaur Offspring:</b> " + flags[kFLAGS.MINOTAUR_SONS_TRIBE_SIZE] + "\n";
         }
         if(flags[kFLAGS.ALRAUNE_SEEDS] > 0)
         {
            _loc2_ += "<b>Alraune daughters:</b> " + flags[kFLAGS.ALRAUNE_SEEDS] + " <b>(Oldest ones: " + (flags[kFLAGS.ALRAUNE_GROWING] - 1) + " days)</b>\n";
         }
         if(_loc2_ != "")
         {
            outputText("\n<b><u>Children</u></b>\n" + _loc2_);
         }
         var _loc3_:String = "";
         _loc3_ += "Amily\n";
         _loc3_ += "Ayane\n";
         _loc3_ += "Arian faux preg\n";
         _loc3_ += "Belisa\n";
         _loc3_ += "Benoit\n";
         _loc3_ += "Cotton\n";
         _loc3_ += "Edryn\n";
         _loc3_ += "Electra\n";
         _loc3_ += "Ember\n";
         _loc3_ += "Etna\n";
         _loc3_ += "Excellia\n";
         _loc3_ += "Female spider\n";
         _loc3_ += "Helia\n";
         _loc3_ += "Isabella\n";
         _loc3_ += "Izma\n";
         _loc3_ += "Joy\n";
         _loc3_ += "Kelly\n";
         _loc3_ += "Kiha\n";
         _loc3_ += "Lily\n";
         _loc3_ += "Loppe\n";
         _loc3_ += "Luna\n";
         _loc3_ += "Lynnette\n";
         _loc3_ += "Marble\n";
         _loc3_ += "Minerva\n";
         _loc3_ += "Mitzi\n";
         _loc3_ += "Nadia\n";
         _loc3_ += "Phylla\n";
         _loc3_ += "Phylla eggs\n";
         _loc3_ += "Sophie\n";
         _loc3_ += "Sheila\n";
         _loc3_ += "Tamani\n";
         _loc3_ += "Tamani\'s Daughters\n";
         _loc3_ += "Tyrantia\n";
         _loc3_ += "Urta\n";
         outputText("\n<b><u>Possible NPC Pregnancies</u></b>\n" + _loc3_);
         var _loc4_:String = "";
         _loc4_ += "Amily\n";
         _loc4_ += "Sand Witch\n";
         _loc4_ += "Urta\n";
         outputText("\n<b><u>Possible NPC Butt Pregnancies</u></b>\n" + _loc4_);
         var _loc5_:String = "Amily, Behemoth, Benoit, Celess *, Cotton, Ember, Izma, Jojo, Loppe, Marble, Minerva, Taoth, Urta, Zenji, \n" + "Anemone, Bunny, Basilisk, Centaur, Cockatrice, Drider eggs, Faerie/Phouka, Frog girl, Goo Girl, Hellhound, Imp, Kelt, Minotaur, Mouse, Sand witch, Satyr, Spider, \n" + "faux preg Goo-stuffed, faux preg OviElixir eggs, Worms semi-permanent, \n" + "Alraune **, Goblin **, Harpy egg **, Harpy egg hatching **\n" + "* = unique pregnancies, ** = racial override";
         outputText("\n<b><u>Possible PC Pregnancies</u></b>\n" + _loc5_);
         var _loc6_:String = "Bee eggs, Drider eggs, Grog girl, Sandtrap Fertile, Sandtrap, Bunny egg transformative";
         outputText("\n<b><u>Possible PC Butt Pregnancies</u></b>\n" + _loc6_);
         this.statsMenu(8);
      }
      
      public function printStatMastery(param1:String) : String
      {
         var _loc2_:String = "";
         var _loc3_:String = player.combatMastery[param1].desc;
         var _loc4_:Number = Number(player.combatMastery[param1].subtype);
         var _loc5_:Number = Number(player.combatMastery[param1].experience);
         var _loc6_:Number = Number(player.combatMastery[param1].level);
         var _loc7_:Number = player.maxCombatLevel(_loc4_);
         _loc2_ += _loc3_ + ":  " + _loc6_ + "/" + _loc7_;
         _loc2_ += " (Exp: " + (_loc6_ < _loc7_ ? _loc5_ + " / " + player.CombatExpToLevelUp(_loc6_,_loc4_) + ")\n" : "MAX)\n");
         _loc2_ += "\t<i>(Effects: +" + _loc6_ + "% damage";
         if(_loc4_ == 1 || _loc4_ == 2)
         {
            _loc2_ += ", +" + 0.5 * Math.round((_loc6_ - 1) / 2) + "% accuracy";
         }
         return _loc2_ + ")</i>\n";
      }
      
      public function displayStatsmastery() : void
      {
         var _loc2_:String = null;
         spriteSelect(null);
         clearOutput();
         displayHeader("Mastery Stats");
         var _loc1_:String = "";
         for(_loc2_ in player.combatMastery)
         {
            _loc1_ += this.printStatMastery(_loc2_);
         }
         if(player.hasPerk(PerkLib.HclassHeavenTribulationSurvivor) || player.hasPerk(PerkLib.Soulless))
         {
            if(player.hasStatusEffect(StatusEffects.DaoOfFire))
            {
               _loc1_ += "<b>Major Dao of Fire:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfFire) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfFire) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfIce))
            {
               _loc1_ += "<b>Major Dao of Ice:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfIce) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfIce) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfLightning))
            {
               _loc1_ += "<b>Major Dao of Lightning:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfLightning) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfDarkness))
            {
               _loc1_ += "<b>Major Dao of Darkness:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfDarkness) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfPoison))
            {
               _loc1_ += "<b>Major Dao of Poison:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfPoison) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfWind))
            {
               _loc1_ += "<b>Minor Dao of Wind:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfWind) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWind) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfBlood))
            {
               _loc1_ += "<b>Minor Dao of Blood:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfBlood) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfWater))
            {
               _loc1_ += "<b>Minor Dao of Water:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfWater) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfWater) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfEarth))
            {
               _loc1_ += "<b>Minor Dao of Earth:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfEarth) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.DaoOfAcid))
            {
               _loc1_ += "<b>Minor Dao of Acid:</b>  ";
               if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% resistance)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.DaoOfAcid) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            if(player.hasStatusEffect(StatusEffects.MartialTraining))
            {
               _loc1_ += "<b>Major Dao of Martial Arts:</b>  ";
               if(player.statusEffectv2(StatusEffects.MartialTraining) == 12)
               {
                  _loc1_ += "12th layer (+300% dmg, +90% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 11)
               {
                  _loc1_ += "11th layer (+250% dmg, +80% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 10)
               {
                  _loc1_ += "10th layer (+200% dmg, +70% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 9)
               {
                  _loc1_ += "9th layer (+150% dmg, +60% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 8)
               {
                  _loc1_ += "8th layer (+130% dmg, +50% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 7)
               {
                  _loc1_ += "7th layer (+110% dmg, +40% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 6)
               {
                  _loc1_ += "6th layer (+90% dmg, +30% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 5)
               {
                  _loc1_ += "5th layer (+70% dmg, +20% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 4)
               {
                  _loc1_ += "4th layer (+50% dmg, +10% physical soulskill power)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 3)
               {
                  _loc1_ += "3rd layer (+30% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 2)
               {
                  _loc1_ += "2nd layer (+20% dmg)";
               }
               else if(player.statusEffectv2(StatusEffects.MartialTraining) == 1)
               {
                  _loc1_ += "1st layer (+10% dmg)";
               }
               else
               {
                  _loc1_ += "None";
               }
               _loc1_ += "\n";
            }
            _loc1_ += "\n";
         }
         if(player.teaseLevel < player.maxTeaseLevel())
         {
            _loc1_ += "<b>Tease Skill:</b>  " + player.teaseLevel + " / " + player.maxTeaseLevel() + " (Exp: " + player.teaseXP + " / " + player.teaseExpToLevelUp() + ")\n";
         }
         else
         {
            _loc1_ += "<b>Tease Skill:</b>  " + player.teaseLevel + " / " + player.maxTeaseLevel() + " (Exp: MAX)\n";
         }
         _loc1_ += "\t<i>(Effects: +" + combat.teases.masteryBonusDamageTease() * 100 + "% damage)</i>\n";
         _loc1_ += "\n";
         if(player.miningLevel < player.maxMiningLevel())
         {
            _loc1_ += "<b>Mining Skill:</b>  " + player.miningLevel + " / " + player.maxMiningLevel() + " (Exp: " + player.miningXP + " / " + player.MiningExpToLevelUp() + ")\n";
         }
         else
         {
            _loc1_ += "<b>Mining Skill:</b>  " + player.miningLevel + " / " + player.maxMiningLevel() + " (Exp: MAX)\n";
         }
         _loc1_ += "\n";
         if(player.farmingLevel < player.maxFarmingLevel())
         {
            _loc1_ += "<b>Farming Skill:</b>  " + player.farmingLevel + " / " + player.maxFarmingLevel() + " (Exp: " + player.farmingXP + " / " + player.FarmExpToLevelUp() + ")\n";
         }
         else
         {
            _loc1_ += "<b>Farming Skill:</b>  " + player.farmingLevel + " / " + player.maxFarmingLevel() + " (Exp: MAX)\n";
         }
         _loc1_ += "\n";
         if(player.herbalismLevel < player.maxHerbalismLevel())
         {
            _loc1_ += "<b>Herbalism Skill:</b>  " + player.herbalismLevel + " / " + player.maxHerbalismLevel() + " (Exp: " + player.herbalismXP + " / " + player.HerbExpToLevelUp() + ")\n";
         }
         else
         {
            _loc1_ += "<b>Herbalism Skill:</b>  " + player.herbalismLevel + " / " + player.maxHerbalismLevel() + " (Exp: MAX)\n";
         }
         _loc1_ += "\n";
         _loc1_ += player.alchemySkillStat.describe(true);
         _loc1_ += "\n";
         if(Crafting.gooProduced > 0)
         {
            _loc1_ += "<i>Stinky goo produced:</i> " + formatNumber(Crafting.gooProduced) + "\n";
         }
         if(_loc1_ != "")
         {
            outputText("\n<b><u>Mastery</u></b>\n" + _loc1_);
         }
         this.statsMenu(9);
      }
      
      public function levelUp(param1:Boolean = false) : void
      {
         if(!param1)
         {
            player.XP -= player.requiredXP();
         }
         if(player.negativeLevel > 0)
         {
            --player.negativeLevel;
            return;
         }
         if(player.level >= CoC.instance.levelCap)
         {
            return;
         }
         player.level += 1;
         pc.HPChange(player.maxHP(),false,false);
         var _loc2_:Number = 1;
         var _loc3_:Number = 5;
         if(player.hasPerk(PerkLib.AscensionAdvTrainingX))
         {
            _loc3_ += player.perkv1(PerkLib.AscensionAdvTrainingX) * 4;
         }
         if(player.level <= 9)
         {
            _loc2_ *= 2;
            _loc3_ *= 2;
         }
         if(player.level == 1)
         {
            _loc2_ *= 3;
            _loc3_ *= 3;
         }
         player.perkPoints += _loc2_;
         player.statPoints += _loc3_;
      }
      
      public function levelUpTo(param1:int) : void
      {
         if(param1 > player.level)
         {
            this.lUFSMM(param1 - player.level,true);
         }
      }
      
      public function levelUpMultipleTimes(param1:int) : void
      {
         this.lUFSMM(param1,true);
      }
      
      public function levelUpMenu() : void
      {
         clearOutput();
         hideMenus();
         mainView.hideMenuButton(MainView.MENU_NEW_MAIN);
         if(player.level >= CoC.instance.levelCap && player.negativeLevel < 1)
         {
            if(player.statPoints > 0)
            {
               this.attributeMenu();
            }
            else
            {
               if(player.perkPoints <= 0)
               {
                  outputText("\n<b>You have reached maximum level and have no levels to restore.</b>");
                  doNext(playerMenu);
                  return;
               }
               this.perkBuyMenu();
            }
         }
         if(player.XP >= player.requiredXP())
         {
            if(settings.lvlUpFast == 1)
            {
               this.levelUpFastMenu();
            }
            else if(settings.lvlUpFast == 2)
            {
               this.lUFSMM();
               if(player.statPoints > 0)
               {
                  doNext(this.attributeMenu);
               }
               else if(player.perkPoints > 0)
               {
                  doNext(this.perkBuyMenu);
               }
               else
               {
                  doNext(playerMenu);
               }
            }
            else
            {
               clearOutput();
               if(player.negativeLevel > 0)
               {
                  this.levelUp();
                  outputText("<b>You have restored " + (player.negativeLevel > 0 ? "one negative level leaving " + num2Text(player.negativeLevel) + " to go." : "the last negative level, regaining your full power!") + "</b>");
                  doNext(playerMenu);
                  return;
               }
               this.levelUp();
               outputText("<b>You are now level " + num2Text(player.level) + "!</b>");
               outputText("\n\nYou have " + num2Text(player.statPoints) + " attribute points and " + num2Text(player.perkPoints) + " perk point" + (player.perkPoints > 1 ? "s" : "") + "!");
               doNext(this.attributeMenu);
            }
         }
         else if(player.statPoints > 0)
         {
            this.attributeMenu();
         }
         else if(player.perkPoints > 0)
         {
            this.perkBuyMenu();
         }
         else
         {
            outputText("<b>ERROR. LEVEL UP PUSHED WHEN PC CANNOT LEVEL OR GAIN PERKS.  PLEASE REPORT THE STEPS TO REPRODUCE THIS BUG TO ORMAEL@GMAIL.COM OR THE FENOXO.COM XIANXIA MOD THREAD.</b>");
            doNext(playerMenu);
         }
      }
      
      public function levelUpFastMenu(param1:Boolean = false) : void
      {
         spriteSelect(null);
         statScreenRefresh();
         clearOutput();
         outputText("\nFast leveling, click the button repeatedly to level up that many times. Press LvlMax to instantly spend all experience.");
         outputText("\n\nPressing \"Done\" will bring you to stat/perk allocation.");
         if(param1)
         {
            if(player.negativeLevel == 0)
            {
               outputText("\n\n<b>You are now level " + num2Text(player.level) + "!</b>");
               outputText("\n\nYou have " + num2Text(player.statPoints) + " attribute points and " + num2Text(player.perkPoints) + " perk point" + (player.perkPoints > 1 ? "s" : "") + "!");
            }
            else
            {
               outputText("\n\n" + Num2Text(player.negativeLevel,100) + " negative level" + (player.negativeLevel > 1 ? "s" : "") + " remaining.");
            }
         }
         menu();
         addButton(0,"Lvl +1",this.lUFSMM,1);
         addButton(1,"Lvl +2",this.lUFSMM,2);
         addButton(2,"Lvl +5",this.lUFSMM,5);
         addButton(3,"Lvl +10",this.lUFSMM,10);
         addButton(4,"LvlMax",this.lUFSMM,CoC.instance.levelCap);
         addButton(14,"Done",this.lUFSMAP);
      }
      
      public function lUFSMM(param1:int = 233, param2:Boolean = false) : void
      {
         if(player.negativeLevel > 0 && (player.XP >= player.requiredXP() || param2))
         {
            outputText("\n<b>Recovered negative levels.</b>");
         }
         if(param1 == CoC.instance.levelCap)
         {
            param1 += player.negativeLevel;
         }
         var _loc3_:int = 1;
         while(_loc3_ <= param1)
         {
            if((player.XP >= player.requiredXP() || param2) && (player.level < CoC.instance.levelCap || player.negativeLevel > 0))
            {
               this.levelUp(param2);
            }
            _loc3_++;
         }
         if(settings.lvlUpFast == 1 && !param2)
         {
            this.levelUpFastMenu(true);
         }
      }
      
      public function lUFSMAP() : void
      {
         if(player.statPoints > 0)
         {
            this.attributeMenu();
         }
         else if(player.perkPoints > 0)
         {
            this.perkBuyMenu();
         }
         else
         {
            playerMenu();
         }
      }
      
      private function attributeMenu() : void
      {
         var _loc4_:PrimaryStat = null;
         clearOutput();
         outputText("You have <b>" + player.statPoints + "</b> left to spend.\n\n");
         var _loc1_:Array = [player.strStat,player.touStat,player.speStat,player.intStat,player.wisStat,player.libStat];
         var _loc2_:Array = [player.tempStr,player.tempTou,player.tempSpe,player.tempInt,player.tempWis,player.tempLib];
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc3_];
            outputText(StatUtils.nameOfStat(_loc4_.statName) + ": ");
            if(_loc4_.core.value < _loc4_.core.max)
            {
               outputText("(" + _loc4_.core.value + " + <b>" + _loc2_[_loc3_] + "</b> → " + (_loc4_.core.value + _loc2_[_loc3_]) + ")");
            }
            else
            {
               outputText("" + _loc4_.core.value);
            }
            outputText(" × " + floor(_loc4_.mult.value * 100) + "%");
            outputText(" + " + floor(_loc4_.train.value));
            outputText(" × " + floor(_loc4_.trainMultValue * 100) + "%");
            outputText(" + " + floor(_loc4_.bonus.value));
            outputText(" = " + floor((_loc4_.core.value + _loc2_[_loc3_]) * _loc4_.mult.value + _loc4_.train.value * _loc4_.trainMultValue + _loc4_.bonus.value));
            if(_loc4_.core.value >= _loc4_.core.max)
            {
               outputText(" (Maximum)");
            }
            outputText("\n");
            _loc3_++;
         }
         menu();
         if(player.statPoints > 0)
         {
            if(player.strStat.core.value + player.tempStr < player.strStat.core.max)
            {
               addButton(0,"Add STR",this.addAttribute,"str",null,null,"Add 1 point (5 points with Shift) to Strength.","Add Strength");
            }
            if(player.touStat.core.value + player.tempTou < player.touStat.core.max)
            {
               addButton(1,"Add TOU",this.addAttribute,"tou",null,null,"Add 1 point (5 points with Shift) to Toughness.","Add Toughness");
            }
            if(player.speStat.core.value + player.tempSpe < player.speStat.core.max)
            {
               addButton(2,"Add SPE",this.addAttribute,"spe",null,null,"Add 1 point (5 points with Shift) to Speed.","Add Speed");
            }
            if(player.intStat.core.value + player.tempInt < player.intStat.core.max)
            {
               addButton(3,"Add INT",this.addAttribute,"int",null,null,"Add 1 point (5 points with Shift) to Intelligence.","Add Intelligence");
            }
            if(player.wisStat.core.value + player.tempWis < player.wisStat.core.max)
            {
               addButton(4,"Add WIS",this.addAttribute,"wis",null,null,"Add 1 point (5 points with Shift) to Wisdom.","Add Wisdom");
            }
            if(player.libStat.core.value + player.tempLib < player.libStat.core.max)
            {
               addButton(10,"Add LIB",this.addAttribute,"lib",null,null,"Add 1 point (5 points with Shift) to Libido.","Add Libido");
            }
         }
         if(player.tempStr > 0)
         {
            addButton(5,"Sub STR",this.subtractAttribute,"str",null,null,"Subtract 1 point (5 points with Shift) from Strength.","Subtract Strength");
         }
         if(player.tempTou > 0)
         {
            addButton(6,"Sub TOU",this.subtractAttribute,"tou",null,null,"Subtract 1 point (5 points with Shift) from Toughness.","Subtract Toughness");
         }
         if(player.tempSpe > 0)
         {
            addButton(7,"Sub SPE",this.subtractAttribute,"spe",null,null,"Subtract 1 point (5 points with Shift) from Speed.","Subtract Speed");
         }
         if(player.tempInt > 0)
         {
            addButton(8,"Sub INT",this.subtractAttribute,"int",null,null,"Subtract 1 point (5 points with Shift) from Intelligence.","Subtract Intelligence");
         }
         if(player.tempWis > 0)
         {
            addButton(9,"Sub WIS",this.subtractAttribute,"wis",null,null,"Subtract 1 point (5 points with Shift) from Wisdom.","Subtract Wisdom");
         }
         if(player.tempLib > 0)
         {
            addButton(11,"Sub LIB",this.subtractAttribute,"lib",null,null,"Subtract 1 point (5 points with Shift) from Libido.","Subtract Libido");
         }
         addButton(12,"Shift",this.mobileShift).hint("It\'s APK users only toggle. Do not use this on SWF builds to prevent potential glitches. (unless you not gonna press Shift)");
         hideStats();
         hideUpDown();
         mainView.hideAllMenuButtons();
         mainView.hideComboBox();
         addButton(13,"Reset",this.resetAttributes);
         addButton(14,"Done",this.finishAttributes);
      }
      
      private function mobileShift() : void
      {
         shiftKeyDown = !shiftKeyDown;
         this.attributeMenu();
      }
      
      private function addAttribute(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 1;
         if(shiftKeyDown)
         {
            _loc2_ = 5;
         }
         if(_loc2_ > player.statPoints)
         {
            _loc2_ = player.statPoints;
         }
         switch(param1)
         {
            case "str":
               _loc3_ = player.strStat.core.max - int(player.strStat.core.value + player.tempStr);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempStr += _loc2_;
               break;
            case "tou":
               _loc3_ = player.touStat.core.max - int(player.touStat.core.value + player.tempTou);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempTou += _loc2_;
               break;
            case "spe":
               _loc3_ = player.speStat.core.max - int(player.speStat.core.value + player.tempSpe);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempSpe += _loc2_;
               break;
            case "int":
               _loc3_ = player.intStat.core.max - int(player.intStat.core.value + player.tempInt);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempInt += _loc2_;
               break;
            case "wis":
               _loc3_ = player.wisStat.core.max - int(player.wisStat.core.value + player.tempWis);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempWis += _loc2_;
               break;
            case "lib":
               _loc3_ = player.libStat.core.max - int(player.libStat.core.value + player.tempLib);
               if(_loc3_ < _loc2_)
               {
                  _loc2_ = _loc3_;
               }
               player.tempLib += _loc2_;
               break;
            default:
               _loc2_ = 0;
         }
         player.statPoints -= _loc2_;
         this.attributeMenu();
      }
      
      private function subtractAttribute(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 1;
         if(shiftKeyDown)
         {
            _loc2_ = 5;
         }
         switch(param1)
         {
            case "str":
               if(player.tempStr < _loc2_)
               {
                  _loc2_ = player.tempStr;
               }
               player.tempStr -= _loc2_;
               break;
            case "tou":
               if(player.tempTou < _loc2_)
               {
                  _loc2_ = player.tempTou;
               }
               player.tempTou -= _loc2_;
               break;
            case "spe":
               if(player.tempSpe < _loc2_)
               {
                  _loc2_ = player.tempSpe;
               }
               player.tempSpe -= _loc2_;
               break;
            case "int":
               if(player.tempInt < _loc2_)
               {
                  _loc2_ = player.tempInt;
               }
               player.tempInt -= _loc2_;
               break;
            case "wis":
               if(player.tempWis < _loc2_)
               {
                  _loc2_ = player.tempWis;
               }
               player.tempWis -= _loc2_;
               break;
            case "lib":
               if(player.tempLib < _loc2_)
               {
                  _loc2_ = player.tempLib;
               }
               player.tempLib -= _loc2_;
               break;
            default:
               _loc2_ = 0;
         }
         player.statPoints += _loc2_;
         this.attributeMenu();
      }
      
      private function resetAttributes() : void
      {
         player.statPoints += player.tempStr;
         player.statPoints += player.tempTou;
         player.statPoints += player.tempSpe;
         player.statPoints += player.tempInt;
         player.statPoints += player.tempWis;
         player.statPoints += player.tempLib;
         player.tempStr = 0;
         player.tempTou = 0;
         player.tempSpe = 0;
         player.tempInt = 0;
         player.tempWis = 0;
         player.tempLib = 0;
         this.attributeMenu();
      }
      
      private function finishAttributes() : void
      {
         shiftKeyDown = false;
         clearOutput();
         if(player.tempStr > 0)
         {
            if(player.tempStr >= 3)
            {
               outputText("Your muscles feel significantly stronger from your time adventuring.\n");
            }
            else
            {
               outputText("Your muscles feel slightly stronger from your time adventuring.\n");
            }
         }
         if(player.tempTou > 0)
         {
            if(player.tempTou >= 3)
            {
               outputText("You feel tougher from all the fights you have endured.\n");
            }
            else
            {
               outputText("You feel slightly tougher from all the fights you have endured.\n");
            }
         }
         if(player.tempSpe > 0)
         {
            if(player.tempSpe >= 3)
            {
               outputText("Your time in combat has driven you to move faster.\n");
            }
            else
            {
               outputText("Your time in combat has driven you to move slightly faster.\n");
            }
         }
         if(player.tempInt > 0)
         {
            if(player.tempInt >= 3)
            {
               outputText("Your time spent fighting the creatures of this realm has sharpened your wit.\n");
            }
            else
            {
               outputText("Your time spent fighting the creatures of this realm has sharpened your wit slightly.\n");
            }
         }
         if(player.tempWis > 0)
         {
            if(player.tempWis >= 3)
            {
               outputText("Your time spent fighting the creatures of this realm has improved your insight.\n");
            }
            else
            {
               outputText("Your time spent fighting the creatures of this realm has improved your insight slightly.\n");
            }
         }
         if(player.tempLib > 0)
         {
            if(player.tempLib >= 3)
            {
               outputText("Your time spent in this realm has made you more lustful.\n");
            }
            else
            {
               outputText("Your time spent in this realm has made you slightly more lustful.\n");
            }
         }
         if(player.tempStr + player.tempTou + player.tempSpe + player.tempInt + player.tempWis + player.tempLib <= 0 || player.statPoints > 0)
         {
            outputText("\nYou may allocate your remaining stat points later.");
         }
         player.strStat.core.value += player.tempStr;
         player.touStat.core.value += player.tempTou;
         player.speStat.core.value += player.tempSpe;
         player.intStat.core.value += player.tempInt;
         player.wisStat.core.value += player.tempWis;
         player.libStat.core.value += player.tempLib;
         player.tempStr = 0;
         player.tempTou = 0;
         player.tempSpe = 0;
         player.tempInt = 0;
         player.tempWis = 0;
         player.tempLib = 0;
         statScreenRefresh();
         shiftKeyDown = false;
         if(player.perkPoints > 0)
         {
            doNext(this.perkBuyMenu);
         }
         else
         {
            doNext(playerMenu);
         }
      }
      
      public function perkBuyMenu() : void
      {
         if(CoC.instance.perkMenu.preferOld)
         {
            this.perkBuyMenuOld();
         }
         else
         {
            CoC.instance.perkMenu.newPerkMenu();
         }
      }
      
      public function perkBuyMenuOld() : void
      {
         var _loc1_:Array = null;
         var _loc2_:PerkType = null;
         var _loc3_:PerkClass = null;
         var _loc4_:* = undefined;
         CoC.instance.perkMenu.preferOld = true;
         clearOutput();
         _loc1_ = PerkTree.availablePerks(player,false);
         hideMenus();
         mainView.hideMenuButton(MainView.MENU_NEW_MAIN);
         if(_loc1_.length == 0)
         {
            outputText("<b>You do not qualify for any perks at present.  </b>In case you qualify for any in the future, you will keep your " + num2Text(player.perkPoints) + " perk point");
            if(player.perkPoints > 1)
            {
               outputText("s");
            }
            outputText(".");
            button(0).show("Next",playerMenu);
            button(1).show("New Menu",CoC.instance.perkMenu.newPerkMenu);
            return;
         }
         outputText("Please select a perk from the drop-down list, then click \'Okay\'.  You can press \'Skip\' to save your perk point for later.\n");
         if(player.perkPoints > 1)
         {
            outputText("You have " + numberOfThings(player.perkPoints,"perk point","perk points") + ".\n\n");
         }
         mainView.linkHandler = this.linkhandler;
         this.perkList = [];
         if(filterChoices[0] == 1)
         {
            _loc1_ = _loc1_.filter(this.filterPerks);
         }
         for each(_loc2_ in _loc1_.sort())
         {
            _loc3_ = new PerkClass(_loc2_,_loc2_.defaultValue1,_loc2_.defaultValue2,_loc2_.defaultValue3,_loc2_.defaultValue4);
            _loc4_ = {
               "label":_loc3_.perkName,
               "perk":_loc3_
            };
            this.perkList.push(_loc4_);
            outputText("<u><a href=\"event:" + this.perkList.indexOf(_loc4_) + "\">" + _loc3_.perkName + "</a></u>\n");
         }
         mainView.hideMenuButton(MainView.MENU_NEW_MAIN);
         menu();
         addButton(1,"Skip",this.perkSkip);
         addButton(3,"New Menu",CoC.instance.perkMenu.newPerkMenu);
         addButton(4,"Filter",this.changeFilter,0).hint("Filter perks by reqired stats");
         if(filterChoices[0] == 1)
         {
            addButton(5,filterChoices[1] == 1 ? "Str Y" : "Str N",this.changeFilter,1);
            addButton(6,filterChoices[2] == 1 ? "Tou Y" : "Tou N",this.changeFilter,2);
            addButton(7,filterChoices[3] == 1 ? "Spe Y" : "Spe N",this.changeFilter,3);
            addButton(8,filterChoices[4] == 1 ? "Int Y" : "Int N",this.changeFilter,4);
            addButton(10,filterChoices[5] == 1 ? "Wis Y" : "Wis N",this.changeFilter,5);
            addButton(11,filterChoices[6] == 1 ? "Lib Y" : "Lib N",this.changeFilter,6);
            addButton(12,filterChoices[7] == 1 ? "Sen Y" : "Sen N",this.changeFilter,7);
            addButton(13,filterChoices[8] == 1 ? "Cor Y" : "Cor N",this.changeFilter,8);
            addButton(9,filterChoices[9] == 1 ? "Other Y" : "Other N",this.changeFilter,9);
            addButton(14,"Clear",this.clearFilter);
         }
      }
      
      public function filterPerks(param1:Object, param2:int, param3:Array) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         _loc4_ = false;
         _loc5_ = false;
         for each(_loc6_ in param1.requirements)
         {
            if(_loc6_.attr == "str" && filterChoices[1] == 1 || _loc6_.attr == "tou" && filterChoices[2] == 1 || _loc6_.attr == "spe" && filterChoices[3] == 1 || _loc6_.attr == "inte" && filterChoices[4] == 1 || _loc6_.attr == "wis" && filterChoices[5] == 1 || _loc6_.attr == "lib" && filterChoices[6] == 1 || _loc6_.attr == "sens" && filterChoices[7] == 1 || _loc6_.attr == "cor" && filterChoices[8] == 1)
            {
               _loc4_ = true;
            }
         }
         if(filterChoices[9] == 1)
         {
            _loc5_ = true;
            for each(_loc7_ in param1.requirements)
            {
               if(_loc7_.attr != null)
               {
                  _loc5_ = false;
               }
            }
         }
         return _loc4_ || _loc5_;
      }
      
      public function changeFilter(param1:int) : void
      {
         if(filterChoices[param1] == 0)
         {
            filterChoices[param1] = 1;
         }
         else
         {
            filterChoices[param1] = 0;
         }
         this.perkBuyMenuOld();
      }
      
      public function clearFilter() : void
      {
         filterChoices = [1,1,1,1,1,1,1,1,1,1];
         this.perkBuyMenuOld();
      }
      
      private function linkhandler(param1:String) : void
      {
         this.perkCbChangeHandler(this.perkList[param1]);
      }
      
      private function perkSelect(param1:PerkClass) : void
      {
         mainView.hideComboBox();
         this.applyPerk(param1);
      }
      
      private function perkSkip() : void
      {
         mainView.hideComboBox();
         playerMenu();
      }
      
      public function perkCbChangeHandler(param1:*) : void
      {
         var _loc2_:PerkClass = null;
         var _loc3_:Array = null;
         var _loc4_:* = undefined;
         var _loc5_:PerkType = null;
         clearOutput();
         _loc2_ = param1.perk;
         outputText("You have selected the following perk:\n");
         outputText("<b>" + _loc2_.perkName + ":</b> " + _loc2_.perkLongDesc);
         CoC.instance.placeComboBoxAfterText();
         _loc3_ = CoC.instance.perkTree.listUnlocks(_loc2_.ptype);
         if(_loc3_.length > 0)
         {
            outputText("<b>Unlocks:</b> <ul>");
            for each(_loc5_ in _loc3_)
            {
               outputText("<li>" + _loc5_.name() + " (" + _loc5_.longDesc + ")</li>");
            }
            outputText("</ul>");
         }
         outputText("If you would like to select this perk, click <b>Okay</b>.  Otherwise, select a new perk, or press <b>Skip</b> to make a decision later.\n");
         if(player.perkPoints > 1)
         {
            outputText("\n\nYou have " + numberOfThings(player.perkPoints,"perk point","perk points") + ".\n\n");
         }
         for each(_loc4_ in this.perkList)
         {
            outputText("<u><a href=\"event:" + this.perkList.indexOf(_loc4_) + "\">" + _loc4_.perk.perkName + "</a></u>\n");
         }
         mainView.linkHandler = this.linkhandler;
         menu();
         addButton(0,"Okay",this.perkSelect,_loc2_);
         addButton(1,"Skip",this.perkSkip);
         addButton(4,"Filter",this.changeFilter,0).hint("Filter perks by reqired stats");
         if(filterChoices[0] == 1)
         {
            addButton(5,filterChoices[1] == 1 ? "Str Y" : "Str N",this.changeFilter,1);
            addButton(6,filterChoices[2] == 1 ? "Tou Y" : "Tou N",this.changeFilter,2);
            addButton(7,filterChoices[3] == 1 ? "Spe Y" : "Spe N",this.changeFilter,3);
            addButton(8,filterChoices[4] == 1 ? "Int Y" : "Int N",this.changeFilter,4);
            addButton(10,filterChoices[5] == 1 ? "Wis Y" : "Wis N",this.changeFilter,5);
            addButton(11,filterChoices[6] == 1 ? "Lib Y" : "Lib N",this.changeFilter,6);
            addButton(12,filterChoices[7] == 1 ? "Sen Y" : "Sen N",this.changeFilter,7);
            addButton(13,filterChoices[8] == 1 ? "Cor Y" : "Cor N",this.changeFilter,8);
            addButton(9,filterChoices[9] == 1 ? "Other Y" : "Other N",this.changeFilter,9);
            addButton(14,"Clear",this.clearFilter);
         }
      }
      
      public function applyPerk(param1:PerkClass) : void
      {
         var list:Array = null;
         var perk:PerkClass = param1;
         clearOutput();
         --player.perkPoints;
         outputText("<b>" + perk.perkName + "</b> gained!");
         player.createPerk(perk.ptype,perk.value1,perk.value2,perk.value3,perk.value4);
         if(perk.ptype == PerkLib.StrongBack3)
         {
            player.itemSlots[12].unlocked = true;
            player.itemSlots[13].unlocked = true;
            player.itemSlots[14].unlocked = true;
         }
         if(perk.ptype == PerkLib.StrongBack2)
         {
            player.itemSlots[9].unlocked = true;
            player.itemSlots[10].unlocked = true;
            player.itemSlots[11].unlocked = true;
         }
         if(perk.ptype == PerkLib.StrongBack)
         {
            player.itemSlots[6].unlocked = true;
            player.itemSlots[7].unlocked = true;
            player.itemSlots[8].unlocked = true;
         }
         if(perk.ptype == PerkLib.TankI || perk.ptype == PerkLib.TankII || perk.ptype == PerkLib.TankIII || perk.ptype == PerkLib.TankIV || perk.ptype == PerkLib.TankV || perk.ptype == PerkLib.TankVI)
         {
            pc.HPChange(player.tou,false,false);
            statScreenRefresh();
         }
         if(perk.ptype == PerkLib.GoliathI || perk.ptype == PerkLib.GoliathII || perk.ptype == PerkLib.GoliathIII || perk.ptype == PerkLib.GoliathIV || perk.ptype == PerkLib.GoliathV || perk.ptype == PerkLib.GoliathVI)
         {
            pc.HPChange(player.str,false,false);
            statScreenRefresh();
         }
         if(perk.ptype == PerkLib.CheetahI || perk.ptype == PerkLib.CheetahII || perk.ptype == PerkLib.CheetahIII || perk.ptype == PerkLib.CheetahIV || perk.ptype == PerkLib.CheetahV || perk.ptype == PerkLib.CheetahVI)
         {
            pc.HPChange(player.spe,false,false);
            statScreenRefresh();
         }
         if(perk.ptype == PerkLib.SeducerResilience)
         {
            pc.HPChange(player.lib,false,false);
            pc.HPChange(player.sens,false,false);
            statScreenRefresh();
         }
         if(perk.ptype == PerkLib.RacialParagon)
         {
            list = Races.AllRacesByName;
            list = sortedBy(list,function(param1:Race):int
            {
               return player.racialScoreCached(param1);
            },true);
            flags[kFLAGS.APEX_SELECTED_RACE] = list[0].id;
         }
         if(perk.ptype == PerkLib.StaffChanneling)
         {
            flags[kFLAGS.STAFF_CHANNELING_MODE] = 1;
         }
         if(perk.ptype == PerkLib.ElementalContractRank4 || perk.ptype == PerkLib.ElementalContractRank8 || perk.ptype == PerkLib.ElementalContractRank12 || perk.ptype == PerkLib.ElementalContractRank16 || perk.ptype == PerkLib.ElementalContractRank20 || perk.ptype == PerkLib.ElementalContractRank24 || perk.ptype == PerkLib.ElementalContractRank28 || perk.ptype == PerkLib.ElementalContractRank32 || perk.ptype == PerkLib.ElementalContractRank36)
         {
            player.addStatusValue(StatusEffects.ArcaneCircle,1,1);
         }
         if(player.perkPoints > 0)
         {
            doNext(this.perkBuyMenu);
         }
         else
         {
            doNext(playerMenu);
         }
      }
      
      public function superPerkBuyMenu(param1:int = 1) : void
      {
         clearOutput();
         outputText("If you meet the requirements and have enough points you can pick one or more super perks.\n\n");
         outputText("<b>Unused super perk points:</b> " + player.superPerkPoints + "\n");
         outputText("<b>Unused perk points:</b> " + player.perkPoints + "\n\n");
         hideMenus();
         mainView.hideMenuButton(MainView.MENU_NEW_MAIN);
         menu();
         if(param1 == 1)
         {
            addButton(0,"SP:ST",this.perkSurvivalTraining).hint("Survival Training (Rank: 1-7)");
            addButton(1,"SP:MyT",this.perkMysticalTraining).hint("Mystical Training (Rank: 1-7)");
            addButton(2,"SP:MaT",this.perkMagicalTraining).hint("Magical Training (Rank: 1-7)");
            if(player.superPerkPoints > 0)
            {
               addButton(10,"Re: Convert",this.superPerkReverseConvertMenu);
            }
            else
            {
               addButtonDisabled(10,"Re: Convert","You need at least 1 super perk point to convert it.");
            }
            if(player.perkPoints > 2)
            {
               addButton(11,"Convert",this.superPerkConvertMenu);
            }
            else
            {
               addButtonDisabled(11,"Convert","You need at least 3 perk points to convert them.");
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 + 5);
            addButton(13,"Next",this.superPerkBuyMenu,param1 + 1);
            addButton(14,"Back",playerMenu);
         }
         if(param1 == 2)
         {
            if(player.superPerkPoints > 0)
            {
               if(player.level >= 10)
               {
                  if(player.hasPerk(PerkLib.HiddenJobBloodDemon))
                  {
                     addButtonDisabled(0,"HJ:BD","You already have this super perk.");
                  }
                  else if(player.freeHiddenJobsSlots() > 0)
                  {
                     addButton(0,"HJ:BD",this.perkHiddenJobBloodDemon).hint("Choose the \'Hidden Job: Blood Demon\' super perk. You\'ve trained in the arts of blood demons, beings that reached mastery of using their own or others blood to great effect. (+10% to OverMax HP, -5% blood spells/soulskills cost, +10% blood spells/soulskills power, you can now learn Blood Spells form Red Manuscripts)");
                  }
                  else
                  {
                     addButtonDisabled(0,"HJ:BD","You do not have a free slot for this hidden job.");
                  }
               }
               else
               {
                  addButtonDisabled(0,"HJ:BD","You need to reach level 10 first.");
               }
               if(player.level >= 20)
               {
                  if(player.hasPerk(PerkLib.WayOfTheBlood))
                  {
                     addButtonDisabled(1,"WOTB","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.HiddenJobBloodDemon))
                  {
                     addButton(1,"WOTB",this.perkWayOfTheBlood).hint("Choose the \'Way of the Blood\' super perk. Blood spells and soulskills gain additional effects that would get better as you progress in this job. (+10% to OverMax HP, -5% blood spells/soulskills cost, +15% blood spells/soulskills power, can learn Blood Soulskills form Crimson Jades)");
                  }
                  else
                  {
                     addButtonDisabled(1,"WOTB","You need to first have the \'Hidden Job: Blood Demon\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(1,"WOTB","You need to reach level 20 first.");
               }
               if(player.level >= 30)
               {
                  if(player.hasPerk(PerkLib.BloodDemonToughness))
                  {
                     addButtonDisabled(2,"BDT","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.WayOfTheBlood))
                  {
                     addButton(2,"BDT",this.perkBloodDemonToughness).hint("Choose the \'Blood Demon Toughness\' super perk. When below 0 HP it would negate any negative effect of other perks that would cause negative HP regen. (+10% to OverMax HP/Base TOU Cap, -5% blood spells/soulskills cost, +20% blood spells/soulskills power, +0,5% HP regen)");
                  }
                  else
                  {
                     addButtonDisabled(2,"BDT","You need to first have the \'Way of the Blood\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(2,"BDT","You need to reach level 30 first.");
               }
               if(player.level >= 40)
               {
                  if(player.hasPerk(PerkLib.MyBloodForBloodPuppies))
                  {
                     addButtonDisabled(3,"MBFBP","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.BloodDemonToughness))
                  {
                     addButton(3,"MBFBP",this.perkMyBloodForBloodPuppies).hint("Choose the \'My Blood for Blood Puppies\' super perk. During fight small part of your blood from into blood puppies that can attack on your behalf with blood magic/soulskills. When you grow in mastery of blood they would grow stronger with you. (+10% to OverMax HP, -5% blood spells/soulskills cost, +25% blood spells/soulskills power)");
                  }
                  else
                  {
                     addButtonDisabled(3,"MBFBP","You need to first have the \'Blood Demon Toughness\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(3,"MBFBP","You need to reach level 40 first.");
               }
               if(player.level >= 50)
               {
                  if(player.hasPerk(PerkLib.YourPainMyPower))
                  {
                     addButtonDisabled(4,"YPMP","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.MyBloodForBloodPuppies))
                  {
                     addButton(4,"YPMP",this.perkYourPainMyPower).hint("Choose the \'Your Pain My Power\' super perk. You can absorb all of blood spilled and wrath generated by enemy under Bleed effects into yourself. Casting spells using HP make them no longer limited by too high wrath. (+10% to OverMax HP, -5% blood spells/soulskills cost, +30% blood spells/soulskills power)");
                  }
                  else
                  {
                     addButtonDisabled(4,"YPMP","You need to first have the \'My Blood for Blood Puppies\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(4,"YPMP","You need to reach level 50 first.");
               }
               if(player.level >= 60)
               {
                  if(player.hasPerk(PerkLib.BloodDemonIntelligence))
                  {
                     addButtonDisabled(5,"BDI","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.YourPainMyPower))
                  {
                     addButton(5,"BDI",this.perkBloodDemonIntelligence).hint("Choose the \'Blood Demon Intelligence\' super perk. Blood Spell durations/shielding effects are increased 2x. (+10% to OverMax HP/Base INT Cap, -5% blood spells/soulskills cost, +35% blood spells/soulskills power, +0,5% HP regen)");
                  }
                  else
                  {
                     addButtonDisabled(5,"BDI","You need to first have the \'Your Pain My Power\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(5,"BDI","You need to reach level 60 first.");
               }
            }
            else
            {
               if(player.hasPerk(PerkLib.HiddenJobBloodDemon))
               {
                  addButtonDisabled(0,"HJ:BD","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(0,"HJ:BD","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.WayOfTheBlood))
               {
                  addButtonDisabled(1,"WOTB","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(1,"WOTB","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.BloodDemonToughness))
               {
                  addButtonDisabled(2,"BDT","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(2,"BDT","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.MyBloodForBloodPuppies))
               {
                  addButtonDisabled(3,"MBFBP","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(3,"MBFBP","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.YourPainMyPower))
               {
                  addButtonDisabled(4,"YPMP","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(4,"YPMP","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.BloodDemonIntelligence))
               {
                  addButtonDisabled(5,"BDI","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(5,"BDI","You do not have enough super perk points to obtain this perk.");
               }
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 - 1);
            addButton(13,"Next",this.superPerkBuyMenu,param1 + 1);
            addButton(14,"Back",playerMenu);
         }
         if(param1 == 3)
         {
            if(player.superPerkPoints > 0)
            {
               if(player.level >= 10)
               {
                  if(player.hasPerk(PerkLib.HiddenJobAsura))
                  {
                     addButtonDisabled(0,"HJ:A","You already have this super perk.");
                  }
                  else if(player.freeHiddenJobsSlots() > 0)
                  {
                     addButton(0,"HJ:A",this.perkHiddenJobAsura).hint("Choose the \'Hidden Job: Asura\' super perk. You have trained in the Way of the Asuras, mastering the art of unleashing wrath to devastating effect. Grants access to the Asura Form, allowing you do deal 3x more damage (this bonus increases 1x with additional semi-transparent arms). Additionally, while in your asura form, gain a +40%/30%/20% bonus to core Strength, Speed, and Toughness values. (+10% to OverMax Wrath)");
                  }
                  else
                  {
                     addButtonDisabled(0,"HJ:A","You do not have a free slot for this hidden job.");
                  }
               }
               else
               {
                  addButtonDisabled(0,"HJ:A","You need to reach level 10 first.");
               }
               if(player.level >= 20)
               {
                  if(player.hasPerk(PerkLib.AbsoluteStrength))
                  {
                     addButtonDisabled(1,"AS","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.HiddenJobAsura))
                  {
                     addButton(1,"AS",this.perkAbsoluteStrength).hint("Choose the \'Absolute Strength\' super perk. Increases Strength based on your current amount of Wrath (+1% str multiplier per 2% of Wrath, up to +50% str multiplier at max wrath). Wrath will no longer decay outside of combat and, with the correct perks, can instead slowly increase. (+10% to OverMax Wrath)");
                  }
                  else
                  {
                     addButtonDisabled(1,"AS","You need to first have the \'Hidden Job: Asura\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(1,"AS","You need to reach level 20 first.");
               }
               if(player.level >= 30)
               {
                  if(player.hasPerk(PerkLib.AsuraStrength))
                  {
                     addButtonDisabled(2,"ASTR","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.AbsoluteStrength))
                  {
                     addButton(2,"ASTR",this.perkAsuraStrength).hint("Choose the \'Asura Strength\' super perk. Asura Form increases physical power to 120%/60%/40% of core Strength, Toughness, and Speed, and generates one additional pair of semi-transparent arms. (+10% to OverMax Wrath/Base STR Cap, +0,5% Wrath generated)");
                  }
                  else
                  {
                     addButtonDisabled(2,"ASTR","You need to first have the \'Absolute Strength\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(2,"ASTR","You need to reach level 30 first.");
               }
               if(player.level >= 40)
               {
                  if(player.hasPerk(PerkLib.ICastAsuraFist))
                  {
                     addButtonDisabled(3,"ICAF","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.AsuraStrength))
                  {
                     addButton(3,"ICAF",this.perkICastAsuraFist).hint("Choose the \'I Cast (Asura) Fist\' super perk. The safe threshold for magic and magical specials is now calculated based on OverMax Wrath, not Max Wrath. Gain +100% more base Max Wrath. (+10% to OverMax Wrath)");
                  }
                  else
                  {
                     addButtonDisabled(3,"ICAF","You need to first have the \'Asura Strength\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(3,"ICAF","You need to reach level 40 first.");
               }
               if(player.level >= 50)
               {
                  if(player.hasPerk(PerkLib.LikeAnAsuraBoss))
                  {
                     addButtonDisabled(4,"LAB","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.ICastAsuraFist))
                  {
                     addButton(4,"LAB",this.perkLikeAnAsuraBoss).hint("Choose the \'Like A-sura Boss\' super perk. Adds a toggle to start in Asura Form at the beginning of combat. While in asura form, increase physical power to 180%/90%/60% of core Strength, Toughness, and Speed, and generate two additional pairs of semi-transparent arms. (+10% to OverMax Wrath)");
                  }
                  else
                  {
                     addButtonDisabled(4,"LAB","You need to first have the \'I Cast (Asura) Fist\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(4,"LAB","You need to reach level 50 first.");
               }
               if(player.level >= 60)
               {
                  if(player.hasPerk(PerkLib.AsuraToughness))
                  {
                     addButtonDisabled(5,"AT","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.LikeAnAsuraBoss))
                  {
                     addButton(5,"AT",this.perkAsuraToughness).hint("Choose the \'Asura Toughness\' super perk. If you can use Warrior\'s Rage, its boost will be increased, and it can even be activated with Asura Form at no additional cost. Gain a +10% boost to OverMax Wrath and Base Toughness Caps, along with a +0.5% increase to Wrath regeneration.)");
                  }
                  else
                  {
                     addButtonDisabled(5,"AT","You need to first have the \'Like A-sura Boss\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(5,"AT","You need to reach level 60 first.");
               }
               if(player.level >= 70)
               {
                  if(player.hasPerk(PerkLib.ItsZerkingTime))
                  {
                     addButtonDisabled(6,"IZT","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.AsuraToughness))
                  {
                     addButton(6,"IZT",this.perkItsZerkingTime).hint("Choose the \'It\'s Zerking Time!!!\' super perk. If you can use Berzerker or Lustzerker, they will activate with Asura Form at no additional cost (with the Prestige Job: Berserker, it will activate at G2). Asura Form increases physical power to 240%/120%/80% of core Strength, Toughness, and Speed, respectively, and generates five pairs of semi-transparent arms. (+10% to OverMax Wrath)");
                  }
                  else
                  {
                     addButtonDisabled(6,"IZT","You need to first have the \'Asura Toughness\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(6,"IZT","You need to reach level 70 first.");
               }
            }
            else
            {
               if(player.hasPerk(PerkLib.HiddenJobAsura))
               {
                  addButtonDisabled(0,"HJ:A","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(0,"HJ:A","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.AbsoluteStrength))
               {
                  addButtonDisabled(1,"AS","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(1,"AS","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.AsuraStrength))
               {
                  addButtonDisabled(2,"ASTR","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(2,"ASTR","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.ICastAsuraFist))
               {
                  addButtonDisabled(3,"ICAF","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(3,"ICAF","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.LikeAnAsuraBoss))
               {
                  addButtonDisabled(4,"LAB","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(4,"LAB","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.AsuraToughness))
               {
                  addButtonDisabled(5,"AT","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(5,"AT","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.ItsZerkingTime))
               {
                  addButtonDisabled(6,"IZT","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(6,"IZT","You do not have enough super perk points to obtain this perk.");
               }
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 - 1);
            addButton(13,"Next",this.superPerkBuyMenu,param1 + 1);
            addButton(14,"Back",playerMenu);
         }
         if(param1 == 4)
         {
            if(player.superPerkPoints > 0)
            {
               if(player.level >= 10)
               {
                  if(player.hasPerk(PerkLib.PrestigeJobGreySage))
                  {
                     addButtonDisabled(0,"HJ:GS","You already have this super perk.");
                  }
                  else if(player.freeHiddenJobsSlots() > 0)
                  {
                     addButton(0,"HJ:GS",this.perkHiddenJobGreySage).hint("Choose the \'Hidden Job: Grey Sage\' super perk. You have mastered the Way of the Grey Sage, allowing you to learn any spell without limitations. (+10% to OverMax Mana)");
                  }
                  else
                  {
                     addButtonDisabled(0,"HJ:GS","You do not have a free slot for this hidden job.");
                  }
               }
               else
               {
                  addButtonDisabled(0,"HJ:GS","You need to reach level 10 first.");
               }
               if(player.level >= 20)
               {
                  if(player.hasPerk(PerkLib.Equilibrium))
                  {
                     addButtonDisabled(1,"Eq","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.PrestigeJobGreySage))
                  {
                     addButton(1,"Eq",this.perkEquilibrium).hint("Choose the \'Equilibrium\' super perk. You can now cast any spell you\'ve learned, even if you\'re missing additional materials or don’t meet the requirements. Slightly increases the cap on stored bones for necromancers. (+10% to OverMax Mana)");
                  }
                  else
                  {
                     addButtonDisabled(1,"Eq","You need to first have the \'Hidden Job: Grey Sage\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(1,"Eq","You need to reach level 20 first.");
               }
               if(player.level >= 30)
               {
                  if(player.hasPerk(PerkLib.GreySageIntelligence))
                  {
                     addButtonDisabled(2,"GSI","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.Equilibrium))
                  {
                     addButton(2,"GSI",this.perkGreySageIntelligence).hint("Choose the \'Grey Sage Intelligence\' super perk. When using Mana Shield with the Defend action, it fully absorbs all attacks, no matter their damage. Additionally grants you a +10% boost to OverMax Mana and Base Intelligence Cap, and a +0.5% increase to Mana regeneration.");
                  }
                  else
                  {
                     addButtonDisabled(2,"GSI","You need to first have the \'Equilibrium\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(2,"GSI","You need to reach level 30 first.");
               }
               if(player.level >= 40)
               {
                  if(player.hasPerk(PerkLib.HyperCasting))
                  {
                     addButtonDisabled(3,"HC","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.GreySageIntelligence))
                  {
                     addButton(3,"HC",this.perkHyperCasting).hint("Choose the \'Hyper Casting\' super perk. Reduces cooldown for spells: -1 for tier 1, -2 for tier 2, and -4 for tier 3. Reduces spell costs by 20%, including bones used in necromancy spells. Allows you to automatically cast buff spells. (+10% to OverMax Mana)");
                  }
                  else
                  {
                     addButtonDisabled(3,"HC","You need to first have the \'Grey Sage Intelligence\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(3,"HC","You need to reach level 40 first.");
               }
               if(player.level >= 50)
               {
                  if(player.hasPerk(PerkLib.WellOfMana))
                  {
                     addButtonDisabled(4,"WoM","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.HyperCasting))
                  {
                     addButton(4,"WoM",this.perkWellOfMana).hint("Choose the \'Well of Mana\' super perk. Mana recovery is increased by (0.1% * core Intelligence value) of max mana. When using the Wait or Defend action, mana recovery is doubled. (+10% boost to OverMax Mana)");
                  }
                  else
                  {
                     addButtonDisabled(4,"WoM","You need to first have the \'Hyper Casting\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(4,"WoM","You need to reach level 50 first.");
               }
               if(player.level >= 60)
               {
                  if(player.hasPerk(PerkLib.GreySageWisdom))
                  {
                     addButtonDisabled(5,"GSW","You already have this super perk.");
                  }
                  else if(player.hasPerk(PerkLib.WellOfMana))
                  {
                     addButton(5,"GSW",this.perkGreySageWisdom).hint("Choose the \'Grey Sage Wisdom\' super perk. Increase damage reduction against spells by 20%. (+10% to OverMax Mana/Base WIS Cap, +0,5% Mana regen)");
                  }
                  else
                  {
                     addButtonDisabled(5,"GSW","You need to first have the \'Well of Mana\' super perk.");
                  }
               }
               else
               {
                  addButtonDisabled(5,"GSW","You need to reach level 60 first.");
               }
            }
            else
            {
               if(player.hasPerk(PerkLib.PrestigeJobGreySage))
               {
                  addButtonDisabled(0,"HJ:GS","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(0,"HJ:GS","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.Equilibrium))
               {
                  addButtonDisabled(1,"Eq","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(1,"Eq","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.GreySageIntelligence))
               {
                  addButtonDisabled(2,"GSI","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(2,"GSI","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.HyperCasting))
               {
                  addButtonDisabled(3,"HC","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(3,"HC","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.WellOfMana))
               {
                  addButtonDisabled(4,"WoM","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(4,"WoM","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.GreySageWisdom))
               {
                  addButtonDisabled(5,"GSW","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(5,"GSW","You do not have enough super perk points to obtain this perk.");
               }
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 - 1);
            addButton(13,"Next",this.superPerkBuyMenu,param1 + 1);
            addButton(14,"Back",playerMenu);
         }
         if(param1 == 5)
         {
            if(player.hasPerk(PerkLib.HiddenJobSwordImmortal))
            {
               addButtonDisabled(0,"HJ:SI","You already have this perk.");
            }
            else if(player.freeHiddenJobsSlots() > 0 && player.hasPerk(PerkLib.SoulApprentice) && player.hasPerk(PerkLib.KillingIntent))
            {
               addButton(0,"HJ:SI",this.perkHiddenJobSwordImmortal).hint("Choose the \'Hidden Job: Sword Immortal\' super perk. You have begun your journey as a novice Sword Immortal, granting a +5% boost to OverMax Wrath, Fatigue, and Soulforce.");
            }
            else
            {
               addButtonDisabled(0,"HJ:SI","You either don\'t have a free slot for this hidden job or do not meet the other requirements (Soul Apprentice and Killing Intent perks).");
            }
            if(player.hasPerk(PerkLib.SwordIntentAura))
            {
               addButtonDisabled(1,"SIA","You already have this perk.");
            }
            else if(player.hasPerk(PerkLib.SoulPersonage) && player.hasPerk(PerkLib.HiddenJobSwordImmortal))
            {
               addButton(1,"SIA",this.perkSwordIntentAura).hint("Choose the \'Sword Intent (Aura)\' super perk. Your Killing Intent can be focused into a Sword Intent aura, enveloping your weapons as long as they are sword-type, granting +5% of core Speed and +10% damage. This effect also applies to flying swords. Gain a +5% boost to OverMax Wrath, Fatigue, and Soulforce.");
            }
            else
            {
               addButtonDisabled(1,"SIA","You need to first have the \'Hidden Job: Sword Immortal\' super perk and Soul Personage perk.");
            }
            if(player.hasPerk(PerkLib.SwordImmortalFirstForm))
            {
               addButtonDisabled(2,"SIFF","You already have this perk.");
            }
            else if(player.hasPerk(PerkLib.SoulWarrior) && player.hasPerk(PerkLib.SwordIntentAura))
            {
               addButton(2,"SIFF",this.perkSwordImmortalFirstForm).hint("Choose the \'Sword Immortal: First Form\' super perk. You\'ve reached the First Form stage. Increase sword intent aura effects (+15% of core Speed, +15% damage) and provides a small boost at the start of combat (+100 Wrath/Soulforce, -100 Fatigue). Gain a +5% bonus to OverMax Wrath, Base Strength, Fatigue, Base Speed, Soulforce, and Base Wisdom Caps.");
            }
            else
            {
               addButtonDisabled(2,"SIFF","You need to first have the \'Sword Intent (Aura)\' super perk and Soul Warrior perk.");
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 - 1);
            addButton(13,"Next",this.superPerkBuyMenu,param1 + 1);
            addButton(14,"Back",playerMenu);
         }
         if(param1 == 6)
         {
            if(player.superPerkPoints > 0)
            {
               if(player.level >= 75)
               {
                  if(player.hasPerk(PerkLib.DeityJobMunchkin))
                  {
                     addButtonDisabled(0,"DJ:M","You already have this perk.");
                  }
                  else if(player.str >= 150 && player.tou >= 150 && player.spe >= 150 && player.inte >= 150 && player.wis >= 150 && player.lib >= 150 && player.sens >= 100 && player.currentBasicJobs() >= 11 && player.currentAdvancedJobs() >= 6 && player.currentPrestigeJobs() >= 2 && player.currentHiddenJobs() >= 1)
                  {
                     addButton(0,"DJ:M",this.perkDeityJobMunchkin).hint("Choose the \'Deity Job: Munchkin\' super munchkin perk. You\'re a Munchkin, an ultimate being that possess a god-like body and powers. (+20% max HP/Lust/Wrath, +10% max SF/Mana/Fatigue, set the maximum negative HP limit to the sum of all stats added up (excluding corruption)");
                  }
                  else
                  {
                     addButtonDisabled(0,"DJ:M","You do not meet the requirements: 150+ in str/tou/spe/inte/wis/lib, 100+ in sensitivity, 11 basic jobs, 6 advanced jobs, 2 prestige jobs, and 1 hidden job.");
                  }
               }
               else
               {
                  addButtonDisabled(0,"DJ:M","You need to reach level 75 first.");
               }
               if(player.level >= 90)
               {
                  if(player.hasPerk(PerkLib.MunchkinAtClosedDoorsCultivation))
                  {
                     addButtonDisabled(1,"M(at)CDC","You already have this perk.");
                  }
                  else if(player.hasPerk(PerkLib.DeityJobMunchkin))
                  {
                     addButton(1,"M(at)CDC",this.perkMunchkinAtClosedDoorsCultivation).hint("Choose the \'Munchkin @Closed Doors Cultivation\' super munchkin perk. (Increase by 3 maximum subpaths that can be cultivated, double final soulskill power (without additional cost increase), double gains from comtemplations and meditations)");
                  }
                  else
                  {
                     addButtonDisabled(1,"M(at)CDC","You do not yet have the \'Deity Job: Munchkin\' super munchkin perk.");
                  }
               }
               else
               {
                  addButtonDisabled(1,"M(at)CDC","You need to reach level 90 first.");
               }
               if(player.level >= 105)
               {
                  if(player.hasPerk(PerkLib.MunchkinAtGym))
                  {
                     addButtonDisabled(2,"M(at)G","You already have this perk.");
                  }
                  else if(player.hasPerk(PerkLib.MunchkinAtClosedDoorsCultivation))
                  {
                     addButton(2,"M(at)G",this.perkMunchkinAtGym).hint("Choose the \'Munchkin @Gym\' super munchkin perk. (+25% to Str/Tou/Spe/Inte/Wis/Lib multi, +100 to sensitivity, increase the caps for mutagen, alchemic, and knowledge multipliers by 5%)");
                  }
                  else
                  {
                     addButtonDisabled(2,"M(at)G","You do not yet have the \'Munchkin @Closed Doors Cultivation\' super munchkin perk.");
                  }
               }
               else
               {
                  addButtonDisabled(2,"M(at)G","You need to reach level 105 first.");
               }
               if(player.level >= 120)
               {
                  if(player.hasPerk(PerkLib.MunchkinAtWork))
                  {
                     addButtonDisabled(3,"M(at)W","You already have this perk.");
                  }
                  else if(player.hasPerk(PerkLib.MunchkinAtGym))
                  {
                     addButton(3,"M(at)W",this.perkMunchkinAtWork).hint("Choose the \'Munchkin @Work\' super munchkin perk. (+10% to OverMax HP / Lust / Wrath / Mana / Soulforce / Fatigue, +2 prestige job slots, +1 hidden job slot)");
                  }
                  else
                  {
                     addButtonDisabled(3,"M(at)W","You do not yet have the \'Munchkin @Gym\' super munchkin perk.");
                  }
               }
               else
               {
                  addButtonDisabled(3,"M(at)W","You need to reach level 120 first.");
               }
               if(player.level >= 135)
               {
                  if(player.hasPerk(PerkLib.MunchkinAtBioLab))
                  {
                     addButtonDisabled(4,"M(at)BL","You already have this perk.");
                  }
                  else if(player.hasPerk(PerkLib.MunchkinAtWork))
                  {
                     addButton(4,"M(at)BL",this.perkMunchkinAtBiolab).hint("Choose the \'Munchkin @Biolab\' super munchkin perk. (Increase core/train caps for stats by 10. +1 to internal mutations slots capacity (+2 for adaptation slots))");
                  }
                  else
                  {
                     addButtonDisabled(4,"M(at)BL","You do not yet have the \'Munchkin @Work\' super munchkin perk.");
                  }
               }
               else
               {
                  addButtonDisabled(4,"M(at)BL","You need to reach level 135 first.");
               }
            }
            else
            {
               if(player.hasPerk(PerkLib.DeityJobMunchkin))
               {
                  addButtonDisabled(0,"DJ:M","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(0,"DJ:M","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.MunchkinAtClosedDoorsCultivation))
               {
                  addButtonDisabled(1,"M(at)CDC","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(1,"M(at)CDC","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.MunchkinAtGym))
               {
                  addButtonDisabled(2,"M(at)G","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(2,"M(at)G","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.MunchkinAtWork))
               {
                  addButtonDisabled(3,"M(at)W","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(3,"M(at)W","You do not have enough super perk points to obtain this perk.");
               }
               if(player.hasPerk(PerkLib.MunchkinAtBioLab))
               {
                  addButtonDisabled(4,"M(at)BL","You already have this perk.");
               }
               else
               {
                  addButtonDisabled(4,"M(at)BL","You do not have enough super perk points to obtain this perk.");
               }
            }
            addButton(12,"Previous",this.superPerkBuyMenu,param1 - 1);
            addButton(13,"Next",this.superPerkBuyMenu,param1 - 5);
            addButton(14,"Back",playerMenu);
         }
      }
      
      private function perkSurvivalTraining() : void
      {
         menu();
         if(player.superPerkPoints > 0)
         {
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX))
            {
               addButtonDisabled(0,"SP:ST(R1)","You already have this super perk.");
            }
            else
            {
               addButton(0,"SP:ST(R1)",this.perkSurvivalTrainingRank1).hint("Choose the \'Survival Training (Rank: 1)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +10%)");
            }
            if(player.level >= 30)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 2)
               {
                  addButtonDisabled(1,"SP:ST(R2)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 1)
               {
                  addButton(1,"SP:ST(R2)",this.perkSurvivalTrainingRank,2).hint("Choose the \'Survival Training (Rank: 2)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +20%)");
               }
               else
               {
                  addButtonDisabled(1,"SP:ST(R2)","You need to first have \'Survival Training (Rank: 1)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(1,"SP:ST(R2)","You need to reach level 30 first.");
            }
            if(player.level >= 60)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 3)
               {
                  addButtonDisabled(2,"SP:ST(R3)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 2)
               {
                  addButton(2,"SP:ST(R3)",this.perkSurvivalTrainingRank,3).hint("Choose the \'Survival Training (Rank: 3)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +30%)");
               }
               else
               {
                  addButtonDisabled(2,"SP:ST(R3)","You need to first have \'Survival Training (Rank: 2)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(2,"SP:ST(R3)","You need to reach level 60 first.");
            }
            if(player.level >= 90)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 4)
               {
                  addButtonDisabled(3,"SP:ST(R4)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 3)
               {
                  addButton(3,"SP:ST(R4)",this.perkSurvivalTrainingRank,4).hint("Choose the \'Survival Training (Rank: 4)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +40%)");
               }
               else
               {
                  addButtonDisabled(3,"SP:ST(R4)","You need to first have \'Survival Training (Rank: 3)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(3,"SP:ST(R4)","You need to reach level 90 first.");
            }
            if(player.level >= 120)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 5)
               {
                  addButtonDisabled(4,"SP:ST(R5)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 4)
               {
                  addButton(4,"SP:ST(R5)",this.perkSurvivalTrainingRank,5).hint("Choose the \'Survival Training (Rank: 5)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +50%)");
               }
               else
               {
                  addButtonDisabled(4,"SP:ST(R5)","You need to first have \'Survival Training (Rank: 4)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(4,"SP:ST(R5)","You need to reach level 120 first.");
            }
            if(player.level >= 150)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 6)
               {
                  addButtonDisabled(5,"SP:ST(R6)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 5)
               {
                  addButton(5,"SP:ST(R6)",this.perkSurvivalTrainingRank,6).hint("Choose the \'Survival Training (Rank: 6)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +60%)");
               }
               else
               {
                  addButtonDisabled(5,"SP:ST(R6)","You need to first have \'Survival Training (Rank: 5)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(5,"SP:ST(R6)","You need to reach level 150 first.");
            }
            if(player.level >= 180)
            {
               if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 7)
               {
                  addButtonDisabled(6,"SP:ST(R7)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 6)
               {
                  addButton(6,"SP:ST(R7)",this.perkSurvivalTrainingRank,7).hint("Choose the \'Survival Training (Rank: 7)\' super perk. You have trained to better survive this realm\'s hostile environment. (+1% to MaxOver HP, MaxOver Lust and Diehard each 3 lvl\'s up to +70%)");
               }
               else
               {
                  addButtonDisabled(6,"SP:ST(R7)","You need to first have \'Survival Training (Rank: 6)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(6,"SP:ST(R7)","You need to reach level 180 first.");
            }
         }
         else
         {
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX))
            {
               addButtonDisabled(0,"SP:ST(R1)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(0,"SP:ST(R1)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 2)
            {
               addButtonDisabled(1,"SP:ST(R2)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(1,"SP:ST(R2)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 3)
            {
               addButtonDisabled(2,"SP:ST(R3)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(2,"SP:ST(R3)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 4)
            {
               addButtonDisabled(3,"SP:ST(R4)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(3,"SP:ST(R4)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 5)
            {
               addButtonDisabled(4,"SP:ST(R5)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(4,"SP:ST(R5)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 6)
            {
               addButtonDisabled(5,"SP:ST(R6)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(5,"SP:ST(R6)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPSurvivalTrainingX) && player.perkv1(PerkLib.SPSurvivalTrainingX) >= 7)
            {
               addButtonDisabled(6,"SP:ST(R7)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(6,"SP:ST(R7)","You do not have enough super perk points to obtain this perk.");
            }
         }
         addButton(14,"Back",this.superPerkBuyMenu,1);
      }
      
      private function perkMysticalTraining() : void
      {
         menu();
         if(player.superPerkPoints > 0)
         {
            if(player.hasPerk(PerkLib.SPMysticalTrainingX))
            {
               addButtonDisabled(0,"SP:MyT(R1)","You already have this super perk.");
            }
            else
            {
               addButton(0,"SP:MyT(R1)",this.perkMysticalTrainingRank1).hint("Choose the \'Mystical Training (Rank: 1)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +10%)");
            }
            if(player.level >= 30)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 2)
               {
                  addButtonDisabled(1,"SP:MyT(R2)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 1)
               {
                  addButton(1,"SP:MyT(R2)",this.perkMysticalTrainingRank,2).hint("Choose the \'Mystical Training (Rank: 2)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +20%)");
               }
               else
               {
                  addButtonDisabled(1,"SP:MyT(R2)","You need to first have \'Mystical Training (Rank: 1)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(1,"SP:MyT(R2)","You need to reach level 30 first.");
            }
            if(player.level >= 60)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 3)
               {
                  addButtonDisabled(2,"SP:MyT(R3)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 2)
               {
                  addButton(2,"SP:MyT(R3)",this.perkMysticalTrainingRank,3).hint("Choose the \'Mystical Training (Rank: 3)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +30%)");
               }
               else
               {
                  addButtonDisabled(2,"SP:MyT(R3)","You need to first have \'Mystical Training (Rank: 2)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(2,"SP:MyT(R3)","You need to reach level 60 first.");
            }
            if(player.level >= 90)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 4)
               {
                  addButtonDisabled(3,"SP:MyT(R4)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 3)
               {
                  addButton(3,"SP:MyT(R4)",this.perkMysticalTrainingRank,4).hint("Choose the \'Mystical Training (Rank: 4)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +40%)");
               }
               else
               {
                  addButtonDisabled(3,"SP:MyT(R4)","You need to first have \'Mystical Training (Rank: 3)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(3,"SP:MyT(R4)","You need to reach level 90 first.");
            }
            if(player.level >= 120)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 5)
               {
                  addButtonDisabled(4,"SP:MyT(R5)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 4)
               {
                  addButton(4,"SP:MyT(R5)",this.perkMysticalTrainingRank,5).hint("Choose the \'Mystical Training (Rank: 5)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +50%)");
               }
               else
               {
                  addButtonDisabled(4,"SP:MyT(R5)","You need to first have \'Mystical Training (Rank: 4)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(4,"SP:MyT(R5)","You need to reach level 120 first.");
            }
            if(player.level >= 150)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 6)
               {
                  addButtonDisabled(5,"SP:MyT(R6)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 5)
               {
                  addButton(5,"SP:MyT(R6)",this.perkMysticalTrainingRank,6).hint("Choose the \'Mystical Training (Rank: 6)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +60%)");
               }
               else
               {
                  addButtonDisabled(5,"SP:MyT(R6)","You need to first have \'Mystical Training (Rank: 5)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(5,"SP:MyT(R6)","You need to reach level 150 first.");
            }
            if(player.level >= 180)
            {
               if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 7)
               {
                  addButtonDisabled(6,"SP:MyT(R7)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 6)
               {
                  addButton(6,"SP:MyT(R7)",this.perkMysticalTrainingRank,7).hint("Choose the \'Mystical Training (Rank: 7)\' super perk. You have trained to better handle mystical energies. (+1% to MaxOver Soulforce, MaxOver Fatigue and +0.1% of Soulforce recovery each 3 lvl\'s up to +70%)");
               }
               else
               {
                  addButtonDisabled(6,"SP:MyT(R7)","You need to first have \'Mystical Training (Rank: 6)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(6,"SP:MyT(R7)","You need to reach level 180 first.");
            }
         }
         else
         {
            if(player.hasPerk(PerkLib.SPMysticalTrainingX))
            {
               addButtonDisabled(0,"SP:MyT(R1)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(0,"SP:MyT(R1)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 2)
            {
               addButtonDisabled(1,"SP:MyT(R2)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(1,"SP:MyT(R2)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 3)
            {
               addButtonDisabled(2,"SP:MyT(R3)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(2,"SP:MyT(R3)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 4)
            {
               addButtonDisabled(3,"SP:MyT(R4)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(3,"SP:MyT(R4)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 5)
            {
               addButtonDisabled(4,"SP:MyT(R5)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(4,"SP:MyT(R5)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 6)
            {
               addButtonDisabled(5,"SP:MyT(R6)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(5,"SP:MyT(R6)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMysticalTrainingX) && player.perkv1(PerkLib.SPMysticalTrainingX) >= 7)
            {
               addButtonDisabled(6,"SP:MyT(R7)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(6,"SP:MyT(R7)","You do not have enough super perk points to obtain this perk.");
            }
         }
         addButton(14,"Back",this.superPerkBuyMenu,1);
      }
      
      private function perkMagicalTraining() : void
      {
         menu();
         if(player.superPerkPoints > 0)
         {
            if(player.hasPerk(PerkLib.SPMagicalTrainingX))
            {
               addButtonDisabled(0,"SP:MaT(R1)","You already have this super perk.");
            }
            else
            {
               addButton(0,"SP:MaT(R1)",this.perkMagicalTrainingRank1).hint("Choose the \'Magical Training (Rank: 1)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +10%)");
            }
            if(player.level >= 30)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 2)
               {
                  addButtonDisabled(1,"SP:MaT(R2)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 1)
               {
                  addButton(1,"SP:MaT(R2)",this.perkMagicalTrainingRank,2).hint("Choose the \'Magical Training (Rank: 2)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +20%)");
               }
               else
               {
                  addButtonDisabled(1,"SP:MaT(R2)","You need to first have \'Magical Training (Rank: 1)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(1,"SP:MaT(R2)","You need to reach level 30 first.");
            }
            if(player.level >= 60)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 3)
               {
                  addButtonDisabled(2,"SP:MaT(R3)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 2)
               {
                  addButton(2,"SP:MaT(R3)",this.perkMagicalTrainingRank,3).hint("Choose the \'Magical Training (Rank: 3)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +30%)");
               }
               else
               {
                  addButtonDisabled(2,"SP:MaT(R3)","You need to first have \'Magical Training (Rank: 2)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(2,"SP:MaT(R3)","You need to reach level 60 first.");
            }
            if(player.level >= 90)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 4)
               {
                  addButtonDisabled(3,"SP:MaT(R4)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 3)
               {
                  addButton(3,"SP:MaT(R4)",this.perkMagicalTrainingRank,4).hint("Choose the \'Magical Training (Rank: 4)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +40%)");
               }
               else
               {
                  addButtonDisabled(3,"SP:MaT(R4)","You need to first have \'Magical Training (Rank: 3)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(3,"SP:MaT(R4)","You need to reach level 90 first.");
            }
            if(player.level >= 120)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 5)
               {
                  addButtonDisabled(4,"SP:MaT(R5)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 4)
               {
                  addButton(4,"SP:MaT(R5)",this.perkMagicalTrainingRank,5).hint("Choose the \'Magical Training (Rank: 5)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +50%)");
               }
               else
               {
                  addButtonDisabled(4,"SP:MaT(R5)","You need to first have \'Magical Training (Rank: 4)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(4,"SP:MaT(R5)","You need to reach level 120 first.");
            }
            if(player.level >= 150)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 6)
               {
                  addButtonDisabled(5,"SP:MaT(R6)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 5)
               {
                  addButton(5,"SP:MaT(R6)",this.perkMagicalTrainingRank,6).hint("Choose the \'Magical Training (Rank: 6)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +60%)");
               }
               else
               {
                  addButtonDisabled(5,"SP:MaT(R6)","You need to first have \'Magical Training (Rank: 5)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(5,"SP:MaT(R6)","You need to reach level 150 first.");
            }
            if(player.level >= 180)
            {
               if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 7)
               {
                  addButtonDisabled(6,"SP:MaT(R7)","You already have this super perk.");
               }
               else if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 6)
               {
                  addButton(6,"SP:MaT(R7)",this.perkMagicalTrainingRank,4).hint("Choose the \'Magical Training (Rank: 7)\' super perk. You have trained to better handle magical energies. (+1% to MaxOver Mana, MaxOver Wrath and +0.1% of Mana recovery each 3 lvl\'s up to +70%)");
               }
               else
               {
                  addButtonDisabled(6,"SP:MaT(R7)","You need to first have \'Magical Training (Rank: 6)\' super perk.");
               }
            }
            else
            {
               addButtonDisabled(6,"SP:MaT(R7)","You need to reach level 180 first.");
            }
         }
         else
         {
            if(player.hasPerk(PerkLib.SPMagicalTrainingX))
            {
               addButtonDisabled(0,"SP:MaT(R1)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(0,"SP:MaT(R1)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 2)
            {
               addButtonDisabled(1,"SP:MaT(R2)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(1,"SP:MaT(R2)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 3)
            {
               addButtonDisabled(2,"SP:MaT(R3)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(2,"SP:MaT(R3)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 4)
            {
               addButtonDisabled(3,"SP:MaT(R4)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(3,"SP:MaT(R4)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 5)
            {
               addButtonDisabled(4,"SP:MaT(R5)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(4,"SP:MaT(R5)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 6)
            {
               addButtonDisabled(5,"SP:MaT(R6)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(5,"SP:MaT(R6)","You do not have enough super perk points to obtain this perk.");
            }
            if(player.hasPerk(PerkLib.SPMagicalTrainingX) && player.perkv1(PerkLib.SPMagicalTrainingX) >= 7)
            {
               addButtonDisabled(6,"SP:MaT(R7)","You already have this perk.");
            }
            else
            {
               addButtonDisabled(6,"SP:MaT(R7)","You do not have enough super perk points to obtain this perk.");
            }
         }
         addButton(14,"Back",this.superPerkBuyMenu,1);
      }
      
      private function perkSurvivalTrainingRank1() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.SPSurvivalTrainingX,1,0,0,0);
         clearOutput();
         outputText("You gained the \'Survival Training (Rank: 1)\' super perk.");
         doNext(this.perkSurvivalTraining);
      }
      
      private function perkSurvivalTrainingRank(param1:Number) : void
      {
         --player.superPerkPoints;
         player.addPerkValue(PerkLib.SPSurvivalTrainingX,1,1);
         clearOutput();
         outputText("Your \'Survival Training (Rank: " + (param1 - 1) + ")\' super perk has become \'Survival Training (Rank: " + param1 + ")\'.");
         doNext(this.perkSurvivalTraining);
      }
      
      private function perkMysticalTrainingRank1() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.SPMysticalTrainingX,1,0,0,0);
         clearOutput();
         outputText("You gained the \'Mystical Training (Rank: 1)\' super perk.");
         doNext(this.perkMysticalTraining);
      }
      
      private function perkMysticalTrainingRank(param1:Number) : void
      {
         --player.superPerkPoints;
         player.addPerkValue(PerkLib.SPMysticalTrainingX,1,1);
         clearOutput();
         outputText("Your \'Mystical Training (Rank: " + (param1 - 1) + ")\' super perk has become \'Mystical Training (Rank: " + param1 + ")\'.");
         doNext(this.perkMysticalTraining);
      }
      
      private function perkMagicalTrainingRank1() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.SPMagicalTrainingX,1,0,0,0);
         clearOutput();
         outputText("You gained the \'Magical Training (Rank: 1)\' super perk.");
         doNext(this.perkMagicalTraining);
      }
      
      private function perkMagicalTrainingRank(param1:Number) : void
      {
         --player.superPerkPoints;
         player.addPerkValue(PerkLib.SPMagicalTrainingX,1,1);
         clearOutput();
         outputText("Your \'Magical Training (Rank: " + (param1 - 1) + ")\' super perk has become \'Magical Training (Rank: " + param1 + ")\'.");
         doNext(this.perkMagicalTraining);
      }
      
      private function superPerkReverseConvertMenu() : void
      {
         clearOutput();
         outputText("You sacrifice one super perk point and receive three perk points.");
         player.perkPoints += 3;
         --player.superPerkPoints;
         doNext(this.superPerkBuyMenu,1);
      }
      
      private function superPerkConvertMenu() : void
      {
         clearOutput();
         outputText("You sacrifice three perk points and receive one super perk point.");
         player.perkPoints -= 3;
         ++player.superPerkPoints;
         doNext(this.superPerkBuyMenu,1);
      }
      
      private function perkHiddenJobBloodDemon() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.HiddenJobBloodDemon,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Hidden Job: Blood Demon\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkWayOfTheBlood() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.WayOfTheBlood,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Way of the Blood\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkBloodDemonToughness() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.BloodDemonToughness,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Blood Demon Toughness\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkMyBloodForBloodPuppies() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.MyBloodForBloodPuppies,0,0,0,0);
         clearOutput();
         outputText("You gained the \'My Blood for Blood Puppies\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkYourPainMyPower() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.YourPainMyPower,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Your Pain My Power\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkBloodDemonIntelligence() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.BloodDemonIntelligence,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Blood Demon Intelligence\' super perk.");
         doNext(this.superPerkBuyMenu,2);
      }
      
      private function perkHiddenJobAsura() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.HiddenJobAsura,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Hidden Job: Asura\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkAbsoluteStrength() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.AbsoluteStrength,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Absolute Strength\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkAsuraStrength() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.AsuraStrength,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Asura Strength\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkICastAsuraFist() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.ICastAsuraFist,0,0,0,0);
         clearOutput();
         outputText("You gained the \'I Cast (Asura) Fist\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkLikeAnAsuraBoss() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.LikeAnAsuraBoss,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Like A-sura Boss\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkAsuraToughness() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.AsuraToughness,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Asura Toughness\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkItsZerkingTime() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.ItsZerkingTime,0,0,0,0);
         clearOutput();
         outputText("You gained the \'It\'s Zerking Time!!!\' super perk.");
         doNext(this.superPerkBuyMenu,3);
      }
      
      private function perkHiddenJobGreySage() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.PrestigeJobGreySage,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Hidden Job: Grey Sage\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkEquilibrium() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.Equilibrium,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Equilibrium\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkGreySageIntelligence() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.GreySageIntelligence,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Grey Sage Intelligence\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkHyperCasting() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.HyperCasting,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Hyper Casting\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkWellOfMana() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.WellOfMana,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Well of Mana\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkGreySageWisdom() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.GreySageWisdom,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Grey Sage Wisdom\' super perk.");
         doNext(this.superPerkBuyMenu,4);
      }
      
      private function perkHiddenJobSwordImmortal() : void
      {
         player.createPerk(PerkLib.HiddenJobSwordImmortal,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Hidden Job: Sword Immortal\' super perk.");
         doNext(this.superPerkBuyMenu,5);
      }
      
      private function perkSwordIntentAura() : void
      {
         player.createPerk(PerkLib.SwordIntentAura,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Sword Intent (Aura)\' super perk.");
         doNext(this.superPerkBuyMenu,5);
      }
      
      private function perkSwordImmortalFirstForm() : void
      {
         player.createPerk(PerkLib.SwordImmortalFirstForm,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Sword Immortal: First Form\' super perk.");
         doNext(this.superPerkBuyMenu,5);
      }
      
      private function perkDeityJobMunchkin() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.DeityJobMunchkin,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Deity Job: Munchkin\' super munchkin perk. (Because it\'s too cool to merely be a super perk, right?)");
         doNext(this.superPerkBuyMenu,6);
      }
      
      private function perkMunchkinAtClosedDoorsCultivation() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.MunchkinAtClosedDoorsCultivation,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Munchkin @Closed Doors Cultivation\' super munchkin perk. (Because it\'s too cool to merely be a super perk, right?)");
         doNext(this.superPerkBuyMenu,6);
      }
      
      private function perkMunchkinAtGym() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.MunchkinAtGym,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Munchkin @ Gym\' super munchkin perk. (Because it\'s too cool to merely be a super perk, right?)");
         doNext(this.superPerkBuyMenu,6);
      }
      
      private function perkMunchkinAtWork() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.MunchkinAtWork,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Munchkin @ Work\' super munchkin perk. (Because it\'s too cool to merely be a super perk, right?)");
         doNext(this.superPerkBuyMenu,6);
      }
      
      private function perkMunchkinAtBiolab() : void
      {
         --player.superPerkPoints;
         player.createPerk(PerkLib.MunchkinAtBioLab,0,0,0,0);
         clearOutput();
         outputText("You gained the \'Munchkin @ Biolab\' super munchkin perk. (Because it\'s too cool to merely be a super perk, right?)");
         doNext(this.superPerkBuyMenu,6);
      }
   }
}

