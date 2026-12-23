#include "global.h"
#include "structs/Duelist.h"

s32 IsSameNameCard(u16, u16);

/* the opponent's field cards with the name of a card */
s32 F_08072110(u32 unused, u16 card) {
    s32 i, count;

    for (i = 0, count = 0; i < Duelist[1].slots_used; i++)
        if (IsSameNameCard(Duelist[1].cards[i].card, card)) count++;
    return count;
}
