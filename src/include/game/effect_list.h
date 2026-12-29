#ifndef GAME_EFFECT_LIST_H
#define GAME_EFFECT_LIST_H

#include "structs/CardListParams.h"
#include "structs/DuelState.h"

/* Opens the card list on the cards registered with AddLocationToCardList; the player picks
   `count` of them into DuelState.chosen. */
static inline void OpenEffectCardList(u32 count, enum CardListPurpose purpose) {
    InitCardListScreen(0, count, DuelState.chosen, purpose);
    DuelState.list_step = 0;
    DuelState.overlay = OVERLAY_CARD_LIST;
}

#endif
