#include "global.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void AddToCardGroups(struct CardListHalf *half, u16 card, u32 row);
void F_080AAFC8(u16 *used);
extern u16 card_total_number;

/* fills a list with the copies in the trunk that no deck uses */
void LoadUnusedTrunkIntoList(u16 list) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    u16 used[card_total_number + 1];
    u16 row = 0;
    s32 card;

    F_080AAFC8(used);
    for (card = 1; card <= card_total_number; card++) {
        s32 count = (u8)SaveData.cards[card - 1].count - used[card];
        struct CardListEntry *entry = &half->entries[row];

        if (count > 0) {
            entry->location = count;
            entry->card = card;
            entry->unk_0_19 = 0;
            AddToCardGroups(&CardListData.unk_0[list], card, row);
            row++;
        }
    }
    CardListData.unk_0[list].count = row;
    CardListData.unk_0[list].unk_70BC_0 = 0;
}
