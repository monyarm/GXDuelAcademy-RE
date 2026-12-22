#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"

s32 ConditionTheShallowGrave(struct CardEffectArgs *args) {
    s32 player;
    if (!(u16)ConditionCanActivate(args)) return 0;
    for (player = 0; player < 2; player++) {
        if (NoEmptyFieldSlots(player)) return 0;
        if (CountEffectCandidates(player, CARD_THE_SHALLOW_GRAVE, 0) == 0) return 0;
    }
    return 1;
}
