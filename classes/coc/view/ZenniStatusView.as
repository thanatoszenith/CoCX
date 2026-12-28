package coc.view {
import classes.CoC;
import classes.Scenes.SceneLib;

/** Compact, native-style companion HP bar wholly above the player portrait. */
public class ZenniStatusView extends Block {
    private var hpBar:StatBar;
    public function ZenniStatusView() {
        super({x:MainView.STATBAR_X, y:MainView.STATBAR_BOTTOM-29,
               width:MainView.STATBAR_W, height:28});
        hpBar = new StatBar({width:MainView.STATBAR_W-4, height:26,
            statName:"Zenni HP:", showMax:true, animate:false,
            arrowStyle:"small", barColor:"#00a000", bgColor:"#ff0000", barAlpha:0.6,
            labelFontSz:15, valueFontSz:17});
        addElement(hpBar);
        mouseEnabled = false;
        mouseChildren = false;
        visible = false;
    }
    public function refresh():void {
        if (!CoC.instance || !CoC.instance.player || !SceneLib.zenniScene) {
            visible = false;
            return;
        }
        visible = CoC.instance.inCombat && SceneLib.zenniScene.isTraveling();
        if (!visible) return;
        hpBar.maxValue = SceneLib.zenniScene.partyMaxHP();
        hpBar.value = SceneLib.zenniScene.partyHP();
        hpBar.statName = hpBar.value > 0 ? "Zenni HP:" : "Zenni (down):";
    }
}

}