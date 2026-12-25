#include "global.h"
#include "structs/Duelist.h"

/* puts a card at a place among the opponent's, moving the later ones up */
void InsertOpponentCard(s32 slot, u16 card) {
    s32 i;

    for (i = Duelist[1].slots_used; i > slot; i--) Duelist[1].cards[i] = Duelist[1].cards[i - 1];
    Duelist[1].slots_used++;
    Duelist[1].cards[slot].card = card;
}
