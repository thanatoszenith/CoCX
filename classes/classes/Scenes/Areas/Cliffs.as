package classes.Scenes.Areas
{
   import classes.*;
   import classes.GlobalFlags.kFLAGS;
   import classes.Scenes.API.Encounters;
   import classes.Scenes.API.ExplorationEntry;
   import classes.Scenes.API.GroupEncounter;
   import classes.Scenes.Areas.Cliffs.*;
   import classes.Scenes.Areas.Lake.SwordInStone;
   import classes.Scenes.Dungeons.RiverDungeon.LightningElemental;
   import classes.Scenes.SceneLib;
   
   use namespace namespace1;
   
   public class Cliffs extends BaseContent
   {
      
      public var valkyrieScene:ValkyrieScene = new ValkyrieScene();
      
      public var swordInStone:SwordInStone = new SwordInStone();
      
      public const areaLevel:int = 78;
      
      public var cliffsEncounter:GroupEncounter;
      
      public function Cliffs()
      {
         super();
         onGameInit(this.init);
      }
      
      public function isDiscovered() : Boolean
      {
         return SceneLib.exploration.counters.cliffs > 0;
      }
      
      public function canDiscover() : Boolean
      {
         return !this.isDiscovered() && adjustedPlayerLevel() >= this.areaLevel;
      }
      
      public function timesExplored() : int
      {
         return SceneLib.exploration.counters.cliffs;
      }
      
      private function init() : void
      {
         this.cliffsEncounter = Encounters.group("cliffs",{
            "name":"tombstone",
            "label":"Tombstone",
            "kind":"event",
            "chance":0.5,
            "unique":true,
            "when":function():Boolean
            {
               return !player.hasStatusEffect(StatusEffects.TookStormcallerGravespear) && !player.hasStatusEffect(StatusEffects.StormcallerGravespearNever);
            },
            "call":this.swordInStone.findStormcallerGravespear
         },{
            "name":"valkyrie",
            "label":"Valkyrie",
            "kind":"monster",
            "night":false,
            "call":this.valkyrieEncounter
         },{
            "name":"lightning golem",
            "label":"Lightning Golem",
            "kind":"monster",
            "call":this.golemEncounters
         },{
            "name":"lightning ele",
            "label":"Lightning Elemental",
            "kind":"monster",
            "call":this.cliffsLightningElemental
         },{
            "chance":0.25,
            "name":"nothing",
            "call":this.nothingEncounter,
            "label":"Walk",
            "kind":"walk"
         },{
            "name":"Hollow Star return",
            "label":"Hidden Stair",
            "kind":"place",
            "chance":0.12,
            "when":function():Boolean
            {
               return flags[kFLAGS.ZENNI_HOLLOW_STAR_ENTERED] > 0;
            },
            "call":SceneLib.zenniScene.discoverHollowStar
         },{
            "name":"Hollow Star",
            "label":"Hidden Stair",
            "kind":"place",
            "chance":0.08,
            "when":function():Boolean
            {
               return flags[kFLAGS.ZENNI_HOLLOW_STAR_ENTERED] == 0;
            },
            "call":SceneLib.zenniScene.discoverHollowStar
         },{
            "name":"Zenni laboratory return",
            "label":"Concealed Lab",
            "kind":"place",
            "chance":0.2,
            "when":function():Boolean
            {
               return flags[kFLAGS.ZENNI_MET] > 0;
            },
            "call":SceneLib.zenniScene.enterLab
         },{
            "name":"concealed laboratory",
            "label":"Strange Door",
            "kind":"place",
            "chance":0.15,
            "unique":true,
            "when":function():Boolean
            {
               return flags[kFLAGS.ZENNI_MET] == 0;
            },
            "call":SceneLib.zenniScene.firstMeeting
         },{
            "name":"demonProjects",
            "label":"DemLab Subject",
            "kind":"monster",
            "chance":0.2,
            "when":function():Boolean
            {
               return SceneLib.exploration.demonLabProjectEncountersEnabled();
            },
            "call":SceneLib.exploration.demonLabProjectEncounters
         });
      }
      
      public function exploreCliffs() : void
      {
         explorer.prepareArea(this.cliffsEncounter);
         explorer.setTags("cliffs");
         explorer.prompt = "You explore the cliffs.";
         explorer.onEncounter = function(param1:ExplorationEntry):void
         {
            ++SceneLib.exploration.counters.cliffs;
         };
         explorer.leave.hint("Leave the cliffs");
         explorer.skillBasedReveal(this.areaLevel,this.timesExplored());
         explorer.doExplore();
      }
      
      public function nothingEncounter() : void
      {
         clearOutput();
         outputText("You spend one hour exploring cliffs but you don\'t manage to find anything interesting.");
         if(player.canTrain("tou",player.trainStatCap("tou",50)))
         {
            outputText("But on your way back you feel you\'re a little more used to traveling through this harsh area.");
            player.trainStat("tou",1,player.trainStatCap("tou",50));
         }
         dynStats("tou",0.5);
         endEncounter();
      }
      
      private function cliffsLightningElemental() : void
      {
         clearOutput();
         outputText("We awaits for... ");
         outputText("Lia writing nice intro here.\n\n");
         flags[kFLAGS.RIVER_DUNGEON_ELEMENTAL_MIXER] = 5;
         startCombat(new LightningElemental());
      }
      
      public function golemEncounters() : void
      {
         clearOutput();
         outputText("As you take a stroll, from nearby cliff emerge huge golem. Looks like you have encountered \'true lightning golem\'! You ready your [weapon] for a fight!");
         startCombat(new GolemTrueLightning());
      }
      
      public function valkyrieEncounter() : void
      {
         clearOutput();
         outputText("Making your way across the tundra, you’re surprised to see the thick gray clouds part overhead.  You see a beautiful woman descend from on high, her snow-white wings flapping powerfully behind her back.  Armed with a long spear and shield, and clad in a bronze cuirass and a winged helm, she looks every bit the part of a mighty warrior.\n\n");
         outputText("She touches down gently a few feet before you, her shield and spear raised.  \"<i>You seem a worthy sort to test my skills against, wanderer.  Prepare yourself!</i>\" she shouts, bearing down on you.  She doesn’t look like she’s going to back down -- you ready your [weapon] for a fight!");
         startCombat(new Valkyrie());
      }
   }
}

namespace namespace1 = "classes:CoC";
