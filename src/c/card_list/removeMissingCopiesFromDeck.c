#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "structs/TrunkScreen.h"

s32 RemoveCardFromSideDeck(u32 deck, u32 card);
u16 RemoveCardFromMainDeck(u32 deck, u32 card);
void DrawCopiesOfRow(u16 row);

/* those the trunk no longer has: from the side deck first, then the main deck */
void RemoveMissingCopiesFromDeck(void) {
    struct CardListHalf *half = &CardListData.lists[0];
    s32 i, over;

    for (i = 0; i < half->count; i++) {
        struct CardListEntry *entry = &half->entries[i];

        if ((s32)entry->location > (s32)entry->mark) {
            over = entry->location - entry->mark;
            for (; over > 0; over--)
                if (!RemoveCardFromSideDeck(SAVE_DECK, entry->card)) break;
            for (; over > 0; over--)
                if (!RemoveCardFromMainDeck(SAVE_DECK, entry->card)) break;
            entry->location = entry->mark;
        }
    }
    DrawCopiesOfRow(CardListData.lists[0].chosen);
    if (SaveData.decks[SAVE_DECK].main_count < DECK_MIN_CARDS) TrunkScreen.small_deck_box = 1;
}
