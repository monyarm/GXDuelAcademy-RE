#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 EffectCockroachKnight(struct CardEffectArgs *args) {
    if (args->origin == ORIGIN_GRAVEYARD)
        ReturnCardToDeck(args->player, args->location, 1, LOCATION_CARD(args->location).card);
    return 0;
}
