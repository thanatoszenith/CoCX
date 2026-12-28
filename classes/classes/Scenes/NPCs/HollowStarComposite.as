package classes.Scenes.NPCs {
import classes.*;
import classes.Scenes.SceneLib;

/** Ten individual composite specimens in the sealed Hollow Star annex. */
public class HollowStarComposite extends Monster {
    private static const SPECIMENS:Array = [
        ["Ashen Antlerhound", "a", "a wolf-limbed stag with salamander plates running along its shoulders, each antler glowing with caged heat", "antlers", "gores"],
        ["Gloamglass Harpy", "a", "a feathered silhouette with a dragonfly's transparent wings and crystalline talons, shedding splinters of black light", "talons", "slashes"],
        ["Mire-Eyed Gorgon", "a", "a marsh salamander with serpent coils and a crown of mineral-bright eyes, its wet skin flecked with hard stone", "coils", "strikes"],
        ["Ironjaw Myconid", "an", "an armored boar whose shoulders carry vast shelves of living fungus, with rows of iron teeth along its tusks", "tusks", "gouges"],
        ["Tidebone Leviathan", "a", "a seal-bodied eel draped in bone fins, its broad flippers cutting through a halo of suspended water", "bone fins", "slams"],
        ["Crowned Boneweaver", "a", "an eight-legged weaver with a bird's narrow skull and delicate bone-fine wings that vibrate over a nest of silk", "bone claws", "rakes"],
        ["Thunderbrood Chimera", "a", "a mantis-framed drake, all folded blade limbs and storm-charged scales, with lightning crawling under its translucent throat", "bladed forelegs", "cleaves"],
        ["Lantern Vesperbat", "a", "a great moth-winged bat with a glowing lure above its brow and bands of pale markings that seem to move independently", "hooked claws", "tears"],
        ["Frostbramble Colossus", "a", "a walking mass of frozen bark and wyrm scales, its claws covered with thorny ice that grows again after each movement", "frost thorns", "crushes"],
        ["Star-Scarred Mirrorbeast", "a", "a lynx-shaped dragon hybrid, its fractured hide reflecting the room from a dozen angles that refuse to agree", "mirror claws", "slashes"]
    ];
    private var kind:int;
    private var turn:int = 0;
    override protected function performCombatAction():void {
        turn++;
        var damage:Number = Math.round((str + inte + wis) * .23);
        switch(kind) {
        case 0:
            outputText("The Antlerhound crashes forward, driving its branching antlers under your guard. Embers spill from the cracks between its plates. ");
            player.takePhysDamage(damage, true); player.takeFireDamage(Math.round(damage*.65),true); break;
        case 1:
            outputText("The Harpy banks against the glass wall. Its transparent wings shear the air into glass-edged gusts as it dives. ");
            player.takeWindDamage(damage,true); player.takePhysDamage(Math.round(damage*.55),true); break;
        case 2:
            outputText("The Gorgon's marshy coils lash out. Its crown of eyes turns pale as the water around your feet hardens into a brittle crust. ");
            player.takePoisonDamage(damage,true); player.takeEarthDamage(Math.round(damage*.55),true); break;
        case 3:
            outputText("The Myconid roots its armored hooves and throws a dense cloud of fungal dust around a sudden tusked charge. ");
            player.takePhysDamage(damage,true); player.takeAcidDamage(Math.round(damage*.55),true); break;
        case 4:
            outputText("The Leviathan rolls like a breaking wave. Its bone fins catch the spray and turn it into a wall of needles. ");
            player.takeWaterDamage(damage,true); player.takePhysDamage(Math.round(damage*.60),true); break;
        case 5:
            outputText("The Boneweaver drums its wings against the ceiling and leaps out of the moving shadow of its own silk. ");
            player.takePhysDamage(damage,true); player.takePsychicDamage(Math.round(damage*.45),true); break;
        case 6:
            outputText("The Chimera's mantis blades close in a crossing stroke. Lightning leaps between the teeth of its folded wings. ");
            player.takeLightningDamage(damage,true); player.takePhysDamage(Math.round(damage*.60),true); break;
        case 7:
            outputText("The Vesperbat's lantern brightens until the edges of the chamber vanish. Its claws arrive from the darkness. ");
            player.takeDarknessDamage(damage,true); player.takePsychicDamage(Math.round(damage*.5),true); break;
        case 8:
            outputText("The Colossus lifts a rooted fist. Splinters of ice and earth explode outward while new thorns grow across its shoulder. ");
            player.takeIceDamage(damage,true); player.takeEarthDamage(Math.round(damage*.6),true); break;
        default:
            outputText("The Mirrorbeast splits the reflection of its own body. The true claws strike a heartbeat after a false set tears across your vision. ");
            player.takeMagicDamage(damage,true); player.takeDarknessDamage(Math.round(damage*.6),true); break;
        }
    }
    override public function defeated(hpVictory:Boolean):void { SceneLib.zenniScene.hollowAfterVictory(); }
    override public function won(hpVictory:Boolean, pcCameWorms:Boolean):void { SceneLib.zenniScene.hollowAfterDefeat(); }
    public function HollowStarComposite(index:int=0) {
        kind = Math.max(0, Math.min(9,index));
        var spec:Array = SPECIMENS[kind];
        a = String(spec[1]);
        short = String(spec[0]);
        long = "Before you is " + String(spec[1]) + " " + String(spec[2]) + ". It watches the containment seals as closely as it watches you.";
        createVagina(true, VaginaClass.WETNESS_NORMAL, VaginaClass.LOOSENESS_TIGHT);
        createBreastRow(Appearance.breastCupInverse("C"));
        tallness = 85;
        drop = NO_DROP;
        initStrTouSpeInte(460+kind*46,470+kind*45,430+kind*55,430+kind*47);
        initWisLibSensCor(420+kind*43,120,75,35);
        weaponName = String(spec[3]);
        weaponVerb = String(spec[4]);
        weaponAttack = 155+kind*19;
        armorName = "reinforced composite hide";
        armorDef = 260+kind*28;
        armorMDef = 170+kind*25;
        bonusHP = 2800+kind*425;
        lustVuln = .05;
        level = Math.max(78+kind*4,Math.floor(player.level));
        gems = 0;
        checkMonster();
    }
}
}
