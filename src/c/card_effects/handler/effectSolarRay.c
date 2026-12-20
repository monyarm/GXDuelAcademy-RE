#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/TargetSelect.h"

s32 EffectSolarRay(struct CardEffectArgs *args) {
    s32 slot;
    s32 count;
    u8 location;
    if (!CARD_EFFECT_ARGS_NEGATED(args)) {
        count = 0;
        slot = 0;
        do {
            location = TargetSelect.unk_0[CARD_EFFECT_ARGS_PLAYER_SHIFT(args)][slot];
            if (location != LOCATION_NONE && CallCanTarget(args, location)) {
                count += 1;
            }
            slot += 1;
        } while (slot <= 4);
        if (count > 0) {
            InflictDamage(OPPONENT(CARD_EFFECT_ARGS_PLAYER_SHIFT(args)), count * 600);
        }
    }
    return 0;
}
