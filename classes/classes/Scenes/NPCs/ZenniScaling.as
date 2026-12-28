package classes.Scenes.NPCs {
/**
 * Zenni-only encounter and follower scaling. No global difficulty setting,
 * other monster stat, companion slot, or player statistic is modified.
 *
 * Minimum levels are fixed biological baselines, not recommendations:
 * a low-level visitor cannot weaken Zenni. Scaling applies only above
 * her respective baseline and is capped to prevent runaway numeric values.
 * Formula at levels above baseline: min(2.5, 1 + 0.015 * excessLevels).
 */
public final class ZenniScaling {
    public static const PROTOTYPE_BASE_LEVEL:int = 80;
    public static const PERFECTED_BASE_LEVEL:int = 123;

    public static function baseLevel(perfected:Boolean):int {
        return perfected ? PERFECTED_BASE_LEVEL : PROTOTYPE_BASE_LEVEL;
    }
    public static function effectiveLevel(playerLevel:Number, perfected:Boolean):int {
        return Math.max(baseLevel(perfected), Math.floor(playerLevel));
    }
    public static function multiplier(playerLevel:Number, perfected:Boolean):Number {
        var excess:Number = Math.max(0, Math.floor(playerLevel) - baseLevel(perfected));
        return Math.min(2.5, 1 + excess * 0.015);
    }
    public static function scale(base:Number, playerLevel:Number, perfected:Boolean):Number {
        return Math.round(base * multiplier(playerLevel, perfected));
    }
}
}
