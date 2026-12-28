#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 ConditionReshefTheDarkBeing(struct CardEffectArgs *args, u32 target) {
    s32 i;
    if (!CountMonsters(OPPONENT(args->player))) return 0;
    if (!CountEmptyFieldSlots(args->player)) return 0;
    if (ConditionOncePerTurn(args, target)) {
        for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
            u32 location = Duelist[args->player].hand[i];
            if (LOCATION_U8_CARD(location).race == TYPE_SPELL && location != args->location) return 1;
        }
    }
    return 0;
}
