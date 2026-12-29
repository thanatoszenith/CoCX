package classes.Scenes.NPCs {
import classes.*;
import classes.Scenes.SceneLib;

/** Guardian of the containment annex, fought in two successive bodies. */
public class HollowStarWarden extends Monster {
    private var phase:int;
    private var turn:int=0;
    override protected function performCombatAction():void {
        turn++;
        var d:Number = Math.round((str+inte+wis)*.26);
        if(phase==1) {
            if(turn%3==0) {
                outputText("The Warden pins its shield-arms to the floor and releases a field of rotating metal shards and charged glass. ");
                player.takePhysDamage(d,true);player.takeLightningDamage(Math.round(d*.65),true);
            } else {
                outputText("A hinged forearm unfolds into six cutting edges. The Warden advances with terrible mechanical precision, its cold star-core beating once behind the armor. ");
                player.takePhysDamage(d,true);player.takeEarthDamage(Math.round(d*.45),true);
            }
        } else {
            if(turn%3==0) {
                outputText("The inner Warden cries out in overlapping voices. Fire, ice, and darkness spiral from the bare core in a single focused burst. ");
                player.takeFireDamage(d,true);player.takeIceDamage(Math.round(d*.8),true);player.takeDarknessDamage(Math.round(d*.65),true);
            } else {
                outputText("Its delicate inner limbs fan open, each holding a different shard of the broken shell. The glass catches your image, then cuts through it. ");
                player.takeMagicDamage(d,true);player.takePsychicDamage(Math.round(d*.6),true);
            }
        }
    }
    override public function defeated(hpVictory:Boolean):void { SceneLib.zenniScene.hollowAfterVictory(); }
    override public function won(hpVictory:Boolean,pcCameWorms:Boolean):void { SceneLib.zenniScene.hollowAfterDefeat(); }
    public function HollowStarWarden(stage:int=1) {
        phase = stage == 2 ? 2 : 1;
        a = "the";
        short = phase==1 ? "Hollow Star Warden" : "Warden's Inner Form";
        long = phase==1
            ? "The Hollow Star Warden blocks the passage with a shell of articulated armor and several heavy shield-arms. Behind its glass breastplate, a second figure moves in a dim constellation of fractured lights."
            : "The Warden's broken shell lies behind a tall, many-limbed inner form with translucent plating and a bright exposed core. Its mismatched eyes study the damage you inflicted on its outer body.";
        createVagina(true,VaginaClass.WETNESS_NORMAL,VaginaClass.LOOSENESS_TIGHT);
        createBreastRow(Appearance.breastCupInverse("C"));
        tallness = 108;
        drop = NO_DROP;
        initStrTouSpeInte(phase==1?1050:1280,phase==1?1200:1450,phase==1?950:1400,phase==1?880:1200);
        initWisLibSensCor(phase==1?850:1250,150,100,20);
        weaponName = phase==1 ? "shield blades" : "star glass";
        weaponVerb = "tears";
        weaponAttack = phase==1?480:640;
        armorName = phase==1 ? "shield-plate containment armor" : "living star glass";
        armorDef = phase==1?1000:800;
        armorMDef = phase==1?700:1050;
        bonusHP = phase==1?12500:16000;
        lustVuln = .01;
        level = Math.max(phase==1?123:130,Math.floor(player.level));
        gems=0;
        checkMonster();
    }
}
}
