#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionDDMDifferentDimensionMaster(struct CardEffectArgs *args, u32 a1) {
    s32 i;
    if (!ConditionOncePerTurn(args, a1)) return 0;
    for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
        u32 location = Duelist[args->player].hand[i];
        if (LOCATION_U8_CARD(location).race == TYPE_SPELL && location != args->location) {
            if (!CountEmptyFieldSlots(args->player)) return 0;
            if (!ConditionCanActivate(args, a1)) return 0;
            return (u16)ConditionDeckHasMatch(args, a1);
        }
    }
    return 0;
}
