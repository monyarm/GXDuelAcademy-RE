#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by #5193; #5196; #5202; #5304; #5305; A-Team: Trap Disposal Unit */
s32 CostTributeSelf(struct CardEffectArgs *args) {
    TributeCard(args->player, args->location, LOCATION_CARD(args->location).card);
    return 1;
}
