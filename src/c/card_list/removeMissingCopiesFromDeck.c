#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

s32 F_080E5EDC(u32 deck, u32 card);
u16 F_080E5D4C(u32 deck, u32 card);
void F_080C1654(u16 row);
extern struct
{
    u8 unk_0_0:1;
    u8 unk_0_1:1;
} UnkRam_02019DA8;

/* takes the copies the trunk no longer has out of the deck: from the side deck first, then the main deck */
void RemoveMissingCopiesFromDeck(void) {
    struct CardListHalf *half = &CardListData.unk_0[0];
    s32 i, over;

    for (i = 0; i < half->count; i++) {
        struct CardListEntry *entry = &half->entries[i];

        if ((s32)entry->location > (s32)entry->unk_0_19) {
            over = entry->location - entry->unk_0_19;
            for (; over > 0; over--)
                if (!F_080E5EDC(SAVE_DECK, entry->card)) break;
            for (; over > 0; over--)
                if (!F_080E5D4C(SAVE_DECK, entry->card)) break;
            entry->location = entry->unk_0_19;
        }
    }
    F_080C1654(CardListData.unk_0[0].unk_70C0_0);
    if (SaveData.decks[SAVE_DECK].main_count < 40u) UnkRam_02019DA8.unk_0_1 = 1;
}
