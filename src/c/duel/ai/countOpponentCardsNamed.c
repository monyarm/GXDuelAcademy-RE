#include "global.h"
#include "structs/Duelist.h"

s32 IsSameNameCard(u16, u16);

s32 CountOpponentCardsNamed(u32 unused, u16 card) {
    s32 i, count;

    for (i = 0, count = 0; i < Duelist[1].slots_used; i++)
        if (IsSameNameCard(Duelist[1].cards[i].card, card)) count++;
    return count;
}
