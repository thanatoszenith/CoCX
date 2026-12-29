package classes.Scenes.NPCs
{
   import classes.*;
   import classes.Scenes.SceneLib;
   import classes.display.SpriteDb;
   
   public class ZenniComposite extends Monster
   {
      
      public static const WARDEN:int = 10;
      
      private static const NAMES:Array = ["glassjaw amalgam","mirewing amalgam","basalt brood","bramblemaw amalgam","brineknuckle amalgam","cinderhook amalgam","glassscale stalker","hollow husk","siltmaw coil","thundercoil mass","hollow star warden"];
      
      private static const BODIES:Array = ["A wolf-like head snaps at the air beneath heavy beetle plates. Translucent slime drips from a second jaw-sheath, and scorpion pincers twitch at either shoulder. A segmented stinger jerks up when you move. Nothing in its gaze suggests recognition.","A mottled frog crouches on huge webbed feet. Six bird wings jut above its plated insect abdomen, scattering old feathers as it shifts. Sour liquid runs down its throat. A sound from your direction makes it spring without hesitation.","Five basilisk-serpent necks lift from a black mass of living stone. Amber eyes turn independently above jagged plates. When your foot scrapes the floor, the entire knot of bodies twists toward the vibration.","A tusked boar heaves beneath a tangle of thorned vines. Oversized mantis scythes snap open beside its shoulders while grasping leaves search the air. It reacts to movement with a charge, then keeps moving long after the path is clear.","An orange-black crab shell drags itself forward on massive pincers. An eel-like neck rises from the center, gills dripping brine over swollen toad glands. Everything contracts together, but there is no sign that anything guides the motion."
      ,"An orange fox face twists above a swollen silk-spinning abdomen. Webbing holds ember-red heat sacs against its back, while the hind legs brace for another frantic lunge. It skitters toward warmth rather than watching where it goes.","A lizard stalks across the floor on crystal-sheathed claws. Bat wings fold close to iridescent plates while chameleon eyes turn in opposite directions. Its color shifts against the wall; the sudden lunge that follows is pure reflex.","Pale worm muscles writhe through cracks in a horned beetle shell. Fungal shelves and swollen spore sacs grow from the gaps. Your footsteps set the mouth opening and closing, each motion following the next without thought.","A broad crocodile snout rises above clusters of red leech mouths. Muscular serpent tails drag its dark olive body through the silt. The mouths open when anything warm approaches, and the tails keep pulling even when the body has nowhere to go.","Black-and-yellow hornet plating covers a huge centipede body. Barbed stingers protrude beneath the segments, and blue electrical light flickers through exposed channels. The discharge follows every nearby movement, whether prey or falling debris."
      ,"An eerily beautiful Angeloid face rises from immense hydra coils. Ivory wings frame black demonic horns and circling eye-ring halos; red-orange heat glows under cream and obsidian scales. Two other hydra necks stir beside the central face. Its vacant smile tightens at movement. There is no awareness behind it."];
      
      private static const WARDEN_RECONSTITUTED:String = "The Warden pulls itself upright again. Its beautiful Angeloid mask is torn around the empty smile. Broken eye-rings jerk above black horns, and fire burns along the ragged feathers of its wings. Its hydra necks convulse while exposed nerves hold the ruptured body together. It is a violent reflex, not a new mind awakening.";
      
      private static const LEVELS:Array = [50,54,58,62,66,70,74,78,81,84,88];
      
      private static const STRS:Array = [285,310,350,390,435,470,505,535,585,620,710];
      
      private static const TOUS:Array = [315,340,400,440,475,515,560,605,650,680,730];
      
      private static const SPES:Array = [340,385,420,455,490,550,600,550,630,690,735];
      
      private static const INTES:Array = [200,245,270,310,345,390,425,450,500,545,720];
      
      private static const WISES:Array = [270,280,305,325,365,385,410,445,470,490,730];
      
      private static const HPS:Array = [2000,2700,3200,4000,4900,5600,6300,7000,7600,8300,1800];
      
      private static const WEAPONS:Array = [350,370,410,480,530,560,600,650,700,770,860];
      
      private static const ARMORS:Array = [390,450,510,565,640,710,785,830,910,1000,1080];
      
      private static const MAGIC_ARMORS:Array = [200,220,245,275,300,330,360,390,425,460,540];
      
      private var stage:int;
      
      private var projectedSimulation:Boolean = false;
      
      private var round:int = 0;
      
      private var secondPulse:Boolean = false;
      
      private var lastChampionDamage:Number = 0;
      
      private var lastFollowerDamage:Number = 0;
      
      public function ZenniComposite(param1:int, param2:Boolean = false)
      {
         super();
         this.projectedSimulation = param2;
         this.stage = Math.max(0,Math.min(WARDEN,param1));
         this.a = "a ";
         this.drop = NO_DROP;
         this.lustVuln = 0;
         this.short = NAMES[this.stage];
         this.imageName = "";
         this.long = BODIES[this.stage];
         // Composites are sexless constructs; initialize every required Monster phase.
         this.createBreastRow(0);
         this.initGenderless();
         this.tallness = 72;
         var _loc3_:int = ZenniScaling.PROTOTYPE_BASE_LEVEL;
         var _loc4_:int = ZenniScaling.effectiveLevel(player.level,false);
         this.level = LEVELS[this.stage] + Math.floor((_loc4_ - _loc3_) * 0.8);
         var _loc5_:Number = ZenniScaling.multiplier(player.level,false);
         initStrTouSpeInte(Math.round(STRS[this.stage] * _loc5_),Math.round(TOUS[this.stage] * _loc5_),Math.round(SPES[this.stage] * _loc5_),Math.round(INTES[this.stage] * _loc5_));
         initWisLibSensCor(Math.round(WISES[this.stage] * _loc5_),0,0,0);
         this.weaponName = this.stage == WARDEN ? "reflex-bound hydra jaws" : "grafted claws";
         this.weaponVerb = "mauls";
         this.weaponAttack = Math.round(WEAPONS[this.stage] * _loc5_);
         this.armorName = "composite plating";
         this.armorDef = Math.round(ARMORS[this.stage] * _loc5_);
         this.armorMDef = Math.round(MAGIC_ARMORS[this.stage] * _loc5_);
         this.bonusHP = Math.round(HPS[this.stage] * _loc5_);
         this.gems = 0;
         if(this.stage != WARDEN)
         {
            this.createPerk(PerkLib.EnemyEliteType,0,0,0,0);
         }
         if(this.stage == WARDEN)
         {
            this.createPerk(PerkLib.EnemyBossType,0,0,0,0);
            this.createPerk(PerkLib.MonsterRegeneration,2,0,0,0);
         }
         checkMonster();
      }
      
      public static function spriteAt(param1:int, param2:Boolean = false) : Class
      {
         switch(param1)
         {
            case 0:
               return SpriteDb.s_hollowStarGlassjaw;
            case 1:
               return SpriteDb.s_hollowStarMirewing;
            case 2:
               return SpriteDb.s_hollowStarBasaltBrood;
            case 3:
               return SpriteDb.s_hollowStarBramblemaw;
            case 4:
               return SpriteDb.s_hollowStarBrineknuckle;
            case 5:
               return SpriteDb.s_hollowStarCinderhook;
            case 6:
               return SpriteDb.s_hollowStarGlassscale;
            case 7:
               return SpriteDb.s_hollowStarHollowHusk;
            case 8:
               return SpriteDb.s_hollowStarSiltmaw;
            case 9:
               return SpriteDb.s_hollowStarThundercoil;
            case WARDEN:
               return param2 ? SpriteDb.s_hollowStarWardenPhase2 : SpriteDb.s_hollowStarWardenPhase1;
            default:
               return null;
         }
      }
      
      public static function nameAt(param1:int) : String
      {
         return NAMES[param1];
      }
      
      public static function descriptionAt(param1:int) : String
      {
         return BODIES[param1];
      }
      
      private function strike(param1:String, param2:Number, param3:Boolean = false) : void
      {
         var kind:String = param1;
         var raw:Number = param2;
         var area:Boolean = param3;
         var championBefore:Number = player.HP;
         var followerBefore:Number = SceneLib.zenniScene.isTraveling() ? SceneLib.zenniScene.partyHP() : 0;
         this.lastChampionDamage = 0;
         this.lastFollowerDamage = 0;
         SceneLib.combat.zenniEnemyAreaAttack = area;
         SceneLib.combat.zenniAreaRawDamage = area ? raw : 0;
         try
         {
            if(kind == "phys")
            {
               player.takePhysDamage(raw,true);
            }
            else if(kind == "fire")
            {
               player.takeFireDamage(raw,true);
            }
            else if(kind == "wind")
            {
               player.takeWindDamage(raw,true);
            }
            else if(kind == "earth")
            {
               player.takeEarthDamage(raw,true);
            }
            else if(kind == "acid")
            {
               player.takeAcidDamage(raw,true);
            }
            else if(kind == "poison")
            {
               player.takePoisonDamage(raw,true);
            }
            else if(kind == "water")
            {
               player.takeWaterDamage(raw,true);
            }
            else if(kind == "lightning")
            {
               player.takeLightningDamage(raw,true);
            }
            else if(kind == "magic")
            {
               player.takeMagicDamage(raw,true);
            }
         }
         finally
         {
            SceneLib.combat.zenniEnemyAreaAttack = false;
            SceneLib.combat.zenniAreaRawDamage = 0;
         }
         this.lastChampionDamage = Math.max(0,championBefore - player.HP);
         if(followerBefore > 0)
         {
            this.lastFollowerDamage = Math.max(0,followerBefore - SceneLib.zenniScene.partyHP());
         }
      }
      
      private function impairMovement(param1:String, param2:String, param3:int) : void
      {
         if(this.lastChampionDamage > 0 && !player.statStore.hasBuff(param1))
         {
            player.buff(param1).withText(param2).addSpe(-param3).combatTemporary(2);
         }
         if(this.lastFollowerDamage > 0)
         {
            SceneLib.zenniScene.impairPartyMovement();
         }
      }
      
      private function impairDefense(param1:String, param2:String, param3:int) : void
      {
         if(this.lastChampionDamage > 0 && !player.statStore.hasBuff(param1))
         {
            player.buff(param1).withText(param2).addTou(-param3).combatTemporary(2);
         }
         if(this.lastFollowerDamage > 0)
         {
            SceneLib.zenniScene.impairPartyDefense();
         }
      }
      
      private function naturalPoison() : void
      {
         if(this.lastChampionDamage > 0 && !player.hasStatusEffect(StatusEffects.PoisonDoT))
         {
            player.createStatusEffect(StatusEffects.PoisonDoT,2,0.01,0,0);
         }
      }
      
      override protected function performCombatAction() : void
      {
         var _loc2_:Number = NaN;
         ++this.round;
         var _loc1_:int = rand(3);
         this.lastChampionDamage = 0;
         this.lastFollowerDamage = 0;
         switch(this.stage)
         {
            case 0:
               if(_loc1_ == 0)
               {
                  outputText("The glassjaw springs forward. Wolf jaws snap high while a scorpion pincer closes low. ");
                  this.strike("phys",Math.round(str * 0.55));
               }
               else if(_loc1_ == 1)
               {
                  outputText("The glassjaw\'s translucent mandible clamps down with a sickening wet crack. ");
                  this.strike("phys",Math.round(str * 0.43));
                  this.impairDefense("HollowGlassjawCrush","Glassjaw Grip",7);
               }
               else
               {
                  outputText("The slime along its jaws contracts and sprays acid from between its teeth. ");
                  this.strike("acid",Math.round(inte * 0.55));
                  if(this.lastFollowerDamage > 0)
                  {
                     SceneLib.zenniScene.inhibitPartyRegeneration();
                  }
               }
               break;
            case 1:
               if(_loc1_ == 0)
               {
                  outputText("The mirewing\'s throat swells, then bursts a spray of acidic droplets toward you. ");
                  this.strike("acid",Math.round(inte * 0.72));
               }
               else if(_loc1_ == 1)
               {
                  outputText("Six wings thrash at once, driving a foul gust through the chamber. ");
                  this.strike("wind",Math.round(spe * 0.52),true);
                  this.impairMovement("HollowMireGust","Wing Gust",6);
               }
               else
               {
                  outputText("The mirewing kicks off on its immense webbed feet and crashes toward the nearest moving shape. ");
                  this.strike("phys",Math.round(str * 0.57));
               }
               break;
            case 2:
               if(_loc1_ == 0)
               {
                  outputText("Two stone-coated serpent necks whip outward, striking wherever the movement draws them. ");
                  this.strike("earth",Math.round(str * 0.62));
               }
               else if(_loc1_ == 1)
               {
                  outputText("Amber eyes fix on movement. The heavy stony coils grind inward around their target. ");
                  this.strike("phys",Math.round(str * 0.35));
                  this.impairMovement("HollowBasaltPressure","Stony Pressure",8);
               }
               else
               {
                  outputText("The mass of living rock grinds forward. Sharp fragments scatter from its plates. ");
                  this.strike("earth",Math.round(tou * 0.49),true);
               }
               break;
            case 3:
               if(_loc1_ == 0)
               {
                  outputText("The bramblemaw charges. Tusks tear through a cloud of whipping thorns. ");
                  this.strike("phys",Math.round(str * 0.62));
               }
               else if(_loc1_ == 1)
               {
                  outputText("The huge mantis scythes snap down twice, the second stroke following the first without pause. ");
                  this.strike("phys",Math.round(str * 0.4));
                  this.strike("phys",Math.round(str * 0.2));
               }
               else
               {
                  outputText("The bramblemaw thrashes. Thorned vines whip across the passage, catching at anything in reach. ");
                  this.strike("earth",Math.round(tou * 0.42),true);
                  this.impairMovement("HollowVines","Bramble Snare",9);
               }
               break;
            case 4:
               if(_loc1_ == 0)
               {
                  outputText("The brineknuckle lunges on heavy legs, both crushing pincers closing together. ");
                  this.strike("phys",Math.round(str * 0.64));
               }
               else if(_loc1_ == 1)
               {
                  outputText("The gills along its neck flare, releasing a hard jet of brackish water. ");
                  this.strike("water",Math.round(inte * 0.66));
               }
               else
               {
                  outputText("Swollen glands burst along its side. Venom spatters the chamber in a fine spray. ");
                  this.strike("poison",Math.round(inte * 0.45),true);
                  this.naturalPoison();
               }
               break;
            case 5:
               if(_loc1_ == 0)
               {
                  outputText("The cinderhook flicks glowing strands of silk toward the nearest movement. Heat follows them across the floor. ");
                  this.strike("fire",Math.round(inte * 0.7));
                  this.impairMovement("HollowHotSilk","Scalding Silk",7);
               }
               else if(_loc1_ == 1)
               {
                  outputText("Its fox hindquarters coil and release, throwing the creature into a frantic clawing pounce. ");
                  this.strike("phys",Math.round(str * 0.63));
               }
               else
               {
                  outputText("The heat sacs along its back contract suddenly, venting a cone of flame. ");
                  this.strike("fire",Math.round(inte * 0.83),true);
               }
               break;
            case 6:
               if(_loc1_ == 0)
               {
                  outputText("The glassscale stalker swipes with crystal claws, their edges scraping against your guard. ");
                  this.strike("phys",Math.round(str * 0.61));
               }
               else if(_loc1_ == 1)
               {
                  outputText("Its bat wings snap wide. The sudden downdraft throws grit and sharp fragments across the room. ");
                  this.strike("wind",Math.round(spe * 0.63),true);
               }
               else
               {
                  outputText("Its chameleon eyes turn in different directions. The crystalline hide flashes, pulling your attention away from the claws. ");
                  this.strike("magic",Math.round(inte * 0.35));
                  this.impairMovement("HollowCrystalGlare","Prismatic Glare",9);
               }
               break;
            case 7:
               if(_loc1_ == 0)
               {
                  outputText("The hollow husk convulses forward, driving both beetle horns through the writhing worm muscle. ");
                  this.strike("phys",Math.round(str * 0.62));
               }
               else if(_loc1_ == 1)
               {
                  outputText("The fungal sacs split. A thick cloud of spores spills into the air. ");
                  this.strike("poison",Math.round(inte * 0.65),true);
                  this.naturalPoison();
               }
               else
               {
                  outputText("Its burrowing muscles dig into the floor, tearing loose a shower of sharp stone. ");
                  this.strike("earth",Math.round(tou * 0.43));
               }
               break;
            case 8:
               if(_loc1_ == 0)
               {
                  outputText("The siltmaw coil lunges at movement, its crocodile jaws closing with terrible force. ");
                  this.strike("phys",Math.round(str * 0.65));
                  this.impairDefense("HollowSiltGrip","Crocodile Bite",8);
               }
               else if(_loc1_ == 1)
               {
                  outputText("A cluster of leech mouths latches on. The body shudders as they begin to feed. ");
                  this.strike("phys",Math.round(str * 0.42));
                  _loc2_ = Math.min(Math.round(maxHP() * 0.015),Math.round((this.lastChampionDamage + this.lastFollowerDamage) * 0.35));
                  if(_loc2_ > 0)
                  {
                     HP = Math.min(maxHP(),HP + _loc2_);
                  }
               }
               else
               {
                  outputText("Several serpent tails whip the waterlogged floor, sending silt and spray across the chamber. ");
                  this.strike("water",Math.round(inte * 0.62),true);
               }
               break;
            case 9:
               if(_loc1_ == 0)
               {
                  outputText("Blue light flickers between its segments, then a jagged bolt snaps from the thundercoil\'s armor. ");
                  this.strike("lightning",Math.round(inte * 0.78),true);
               }
               else if(_loc1_ == 1)
               {
                  outputText("Barbed stingers jab out from the convulsing segments, piercing and dripping venom. ");
                  this.strike("phys",Math.round(str * 0.45));
                  this.strike("poison",Math.round(inte * 0.34));
                  this.naturalPoison();
               }
               else
               {
                  outputText("Dozens of legs stamp forward at once. The creature scrapes and claws through everything in front of it. ");
                  this.strike("phys",Math.round(spe * 0.62));
               }
               break;
            default:
               if(!this.secondPulse)
               {
                  if(_loc1_ == 0)
                  {
                     outputText("The Warden\'s hydra necks lash in different directions, each following a movement of its own. ");
                     this.strike("phys",Math.round(str * 0.63));
                  }
                  else if(_loc1_ == 1)
                  {
                     outputText("Fire glows under the Warden\'s pale skin. The heated sacs swell and vent together. ");
                     this.strike("fire",Math.round(inte * 0.76),true);
                  }
                  else
                  {
                     outputText("One of the eye-rings jerks into place. Light snaps outward from the Warden\'s face without warning. ");
                     this.strike("magic",Math.round(wis * 0.55));
                  }
               }
               else if(_loc1_ == 0)
               {
                  outputText("The ruptured Warden convulses. Three hydra throats lunge together, then recoil at different speeds. ");
                  this.strike("phys",Math.round(str * 0.7));
                  this.impairMovement("HollowWardenThrash","Hydra Convulsion",10);
               }
               else if(_loc1_ == 1)
               {
                  outputText("Fire pours through the tears in the Warden\'s feathered wings. The broken feathers whip the flames across the room. ");
                  this.strike("fire",Math.round(inte * 0.86),true);
                  if(this.lastFollowerDamage > 0)
                  {
                     SceneLib.zenniScene.inhibitPartyRegeneration();
                  }
                  this.strike("wind",Math.round(wis * 0.19),true);
               }
               else
               {
                  outputText("Broken eye-rings flash out of sequence. Exposed nerves spark and the Warden jerks forward into the discharge. ");
                  this.strike("magic",Math.round(wis * 0.51),true);
                  this.strike("fire",Math.round(inte * 0.3),true);
               }
         }
      }
      
      override public function takePhysDamage(param1:Number, param2:Boolean = false, param3:Number = 1, param4:Boolean = false) : Number
      {
         return super.takePhysDamage(Math.round(param1 * (this.stage == 2 || this.stage == 7 || this.stage == WARDEN ? 0.94 : 1)),param2,param3,param4);
      }
      
      override public function takeFireDamage(param1:Number, param2:Boolean = false) : Number
      {
         var _loc3_:Number = this.stage == 5 ? 0.65 : (this.stage == 3 ? 1.25 : (this.stage == 7 ? 1.18 : (this.stage == WARDEN ? 0.76 : 1)));
         return super.takeFireDamage(Math.round(param1 * _loc3_),param2);
      }
      
      override public function takeIceDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeIceDamage(Math.round(param1 * (this.stage == 5 ? 1.25 : 1)),param2);
      }
      
      override public function takeLightningDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeLightningDamage(Math.round(param1 * (this.stage == 9 ? 0.94 : (this.stage == 4 ? 1.25 : 1))),param2);
      }
      
      override public function takeAcidDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeAcidDamage(Math.round(param1 * (this.stage == 0 || this.stage == 1 ? 0.75 : 1)),param2);
      }
      
      override public function takeWaterDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeWaterDamage(Math.round(param1 * (this.stage == 4 ? 0.94 : (this.stage == 5 ? 1.2 : 1))),param2);
      }
      
      override public function takeEarthDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeEarthDamage(Math.round(param1 * (this.stage == 2 ? 0.96 : 1)),param2);
      }
      
      override public function takeWindDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeWindDamage(Math.round(param1 * (this.stage == 6 ? 0.8 : 1)),param2);
      }
      
      override public function takePoisonDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takePoisonDamage(Math.round(param1 * (this.stage == 7 ? 0.75 : 1)),param2);
      }
      
      override public function takeMagicDamage(param1:Number, param2:Boolean = false) : Number
      {
         return super.takeMagicDamage(Math.round(param1 * (this.stage == WARDEN ? 0.98 : 1)),param2);
      }
      
      override public function defeated(param1:Boolean) : void
      {
         if(this.stage == WARDEN && param1 && !this.secondPulse)
         {
            this.secondPulse = true;
            this.long = WARDEN_RECONSTITUTED;
            CoC.instance.spriteSelect(spriteAt(WARDEN,true));
            HP = Math.max(1,Math.round(maxHP() * 0.45));
            outputText("The Warden collapses into its own burning coils. The eye-rings crack, wings catch fire, and the hydra necks whip as a second surge passes through its body. The beautiful face rises again with an empty smile. Nothing inside has awakened; the body is only reacting.\n\n");
            SceneLib.combat.combatRoundOver();
            return;
         }
         SceneLib.zenniScene.afterCompositeVictory(this.stage,param1,this.projectedSimulation);
      }
      
      override public function won(param1:Boolean, param2:Boolean) : void
      {
         SceneLib.zenniScene.afterCompositeDefeat(this.projectedSimulation);
      }
   }
}

