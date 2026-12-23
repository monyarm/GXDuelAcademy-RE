#include "global.h"
#include "structs/TextState.h"
#include "structs/DeckPool.h"

s32 F_08079FDC(s32 n) {
    u32 i;

    for (i = 0; i < 100; i++)
        if (deck_pool_table[i].unk_10 - 1 == n) return deck_pool_table[i].unk_C;
    return -1;
}

/* the deck pool has this entry */
s32 F_0807A00C(u32 i) {
    const struct DeckPoolEntry *entries = deck_pool_table;
    const struct Deck *deck = entries[i].deck;

    if (i < 100 && deck != NULL) return 1;
    return 0;
}
