#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* another card in a hand */
s32 ConditionCardDestruction(struct CardEffectArgs *args) {
    s32 i;

    if (Duelist[OPPONENT(args->player)].hand_count != 0) return 1;
    for (i = 0; i < Duelist[args->player].hand_count; i++) {
        if (GetHandCard(args->player, i) != args->location) return 1;
    }
    return 0;
}
