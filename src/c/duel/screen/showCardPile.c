#include "global.h"
#include "structs/CardListParams.h"
#include "structs/DuelState.h"

void InitCardListScreen(u32, u32, void *, u32);

/* source: enum EffectListSource */
void ShowCardPile(u16 source, u16 player) {
    InitCardListScreen(0, 0, NULL, LIST_SHOWN_PILE(source, player));
    DuelState.list_step = 0;
    DuelState.overlay = OVERLAY_CARD_LIST;
}
