#include "global.h"
#include "structs/CardListParams.h"
#include "game/duel.h"

/* the Fusion Deck is shown in a duel */
s32 IsFusionDeckShown(void) {
    if (CardListParams.purpose == LIST_SHOWN && (CardListParams.pile & 15) == EFFECT_LIST_FUSION_DECK)
        return 1;
    return 0;
}
