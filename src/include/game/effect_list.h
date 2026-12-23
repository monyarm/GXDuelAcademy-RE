#ifndef GAME_EFFECT_LIST_H
#define GAME_EFFECT_LIST_H

#include "structs/DuelState.h"

/* Opens the card list on the cards registered with RemoveCardFromEffectRegister; the player picks
   `count` of them into DuelState.chosen. */
static inline void OpenEffectCardList(u32 count, u32 kind) {
    InitEffectDialogue(0, count, DuelState.chosen, kind);
    DuelState.unk_1C_30 = 0;
    DuelState.unk_20_0 = 0;
    DuelState.unk_0_0 = 2;
}

#endif
