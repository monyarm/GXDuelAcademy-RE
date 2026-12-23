#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CostLadyAssailantOfFlames(struct CardEffectArgs *args) {
    s32 i;
    CleanupCardActions();
    for (i = 0; i < 3 && Duelist[args->player].deck_count > 2u; i++) {
        SendCardToGraveyard(Duelist[args->player].deck[i], CARD_DESTINATION_REMOVED, args->location);
    }
    ProcessCardActions();
    return 1;
}
