#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* name: low confidence, shared by #6135; Dark Factory of Mass Production; Keldo */
s32 ConditionGraveyardHasTwoMonsters(struct CardEffectArgs *args) {
    return (s32)CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                      0) > 1;
}
