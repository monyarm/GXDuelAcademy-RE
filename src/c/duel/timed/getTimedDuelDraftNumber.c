#include "global.h"
#include "structs/TextState.h"
#include "structs/DeckPool.h"
#include "structs/SaveData.h"

s32 GetTimedDuelDraftNumber(s32 n) {
    u32 i;

    for (i = 0; i < TIMED_DUEL_COUNT; i++)
        if (deck_pool_table[i].number - 1 == n) return deck_pool_table[i].draft_number;
    return -1;
}

s32 IsDeckPoolEntryUsed(u32 i) {
    const struct DeckPoolEntry *entries = deck_pool_table;
    const struct Deck *deck = entries[i].deck;

    if (i < TIMED_DUEL_COUNT && deck != NULL) return 1;
    return 0;
}
