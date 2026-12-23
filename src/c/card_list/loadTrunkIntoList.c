#include "global.h"
#include "structs/MapMenu.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

void F_080AA648(struct CardListHalf *half, u16 card, u32 row);
extern const u16 card_total_number;

/* fills a list with the cards of the trunk */
void LoadTrunkIntoList(u16 list) {
    struct CardListHalf *half = &CardListData.unk_0[list];
    u16 row = 0;
    s32 card;

    for (card = 1; card <= card_total_number; card++) {
        s32 count = (u8)SaveData.cards[card - 1].count;

        struct CardListEntry *entry = &half->entries[row];

        if (count > 0) {
            entry->location = count;
            entry->card = card;
            entry->unk_0_19 = 0;
            F_080AA648(&CardListData.unk_0[list], card, row);
            row++;
        }
    }
    CardListData.unk_0[list].count = row;
    CardListData.unk_0[list].unk_70BC_0 = 0;
}
