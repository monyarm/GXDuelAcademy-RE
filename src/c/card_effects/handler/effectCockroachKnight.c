#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectCockroachKnight(struct CardEffectArgs *args) {
    if (args->sub_event == 4) F_0801859C(args->player, args->location, 1, LOCATION_CARD(args->location).card);
    return 0;
}
