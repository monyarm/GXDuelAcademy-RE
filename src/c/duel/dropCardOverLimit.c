#include "global.h"
#include "structs/Duelist.h"

s32 IsSameNameCard(u32 card, u32 other);

/* takes a copy of a card out of the opponent's cards; 0 if there is none */
u32 DropCardOverLimit(u16 card) {
    s32 i, j;

    for (i = 0; i < Duelist[1].slots_used; i++) {
        if (IsSameNameCard(Duelist[1].cards[i].card, card)) {
            for (j = i; j < Duelist[1].slots_used; j++)
                Duelist[1].cards[j].card = Duelist[1].cards[j + 1].card;
            Duelist[1].slots_used--;
            return 1;
        }
    }
    return 0;
}
