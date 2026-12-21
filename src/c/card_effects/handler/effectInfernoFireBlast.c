#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectInfernoFireBlast(struct CardEffectArgs *args) {
    u8 *duelist;
    s32 damage;
    s32 count;
    u8 *p;

    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        count = CARD_EFFECT_ARGS_TARGET_COUNT(args);
        if (count == 1 && CallCanTarget(args, args->target) != 0) {
            damage = count - CARD_EFFECT_ARGS_PLAYER_SHIFT(args);
            InflictDamage(damage, F_080122EC(args->target));
            duelist = (u8 *)Duelist;
            p = duelist + 0x2B08 * CARD_EFFECT_ARGS_PLAYER_SHIFT(args);
            p[0x2AF0] |= 0x20;
        }
    }
    return 0;
}
