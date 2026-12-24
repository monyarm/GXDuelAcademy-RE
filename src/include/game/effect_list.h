#ifndef GAME_EFFECT_LIST_H
#define GAME_EFFECT_LIST_H

#include "structs/DuelState.h"

/* Opens the card list on the cards registered with AddLocationToCardList; the player picks
   `count` of them into DuelState.chosen. */
static inline void OpenEffectCardList(u32 count, u32 kind) {
    InitCardListScreen(0, count, DuelState.chosen, kind);
    DuelState.list_step = 0;
    DuelState.overlay = OVERLAY_CARD_LIST;
}

#endif
