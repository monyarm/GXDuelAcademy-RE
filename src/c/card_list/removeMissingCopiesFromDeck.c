#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"
#include "structs/TrunkScreen.h"

s32 RemoveCardFromSideDeck(u32 deck, u32 card);
u16 RemoveCardFromMainDeck(u32 deck, u32 card);
void DrawCopiesOfRow(u16 row);

/* those the trunk no longer has: from the side deck first, then the main deck */
void RemoveMissingCopiesFromDeck(void) {
    struct CardListHalf *half = &CardListData.unk_0[0];
    s32 i, over;

    for (i = 0; i < half->count; i++) {
        struct CardListEntry *entry = &half->entries[i];

        if ((s32)entry->location > (s32)entry->unk_0_19) {
            over = entry->location - entry->unk_0_19;
            for (; over > 0; over--)
                if (!RemoveCardFromSideDeck(SAVE_DECK, entry->card)) break;
            for (; over > 0; over--)
                if (!RemoveCardFromMainDeck(SAVE_DECK, entry->card)) break;
            entry->location = entry->unk_0_19;
        }
    }
    DrawCopiesOfRow(CardListData.unk_0[0].unk_70C0_0);
    if (SaveData.decks[SAVE_DECK].main_count < 40u) TrunkScreen.small_deck_box = 1;
}
