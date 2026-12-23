#include "global.h"
#include "structs/SaveData.h"
extern u16 card_total_number;
u32 F_0800F898(u32 card);
void UpdateHeadChecksum(void);

/* adds copies of every card to the trunk, up to 255 of each */
void AddCopiesOfEveryCard(s32 copies) {
    u16 card;

    for (card = 1; card <= card_total_number; card++) {
        u8 owned = SaveData.cards[card - 1].count;

        if (owned == 0) SaveData.cards[card - 1].unk_8 = F_0800F898(card);
        if (SaveData.cards[card - 1].count + copies <= 254)
            SaveData.cards[card - 1].count = (u8)(SaveData.cards[card - 1].count + copies);
        else SaveData.cards[card - 1].count = 255;
    }
    UpdateHeadChecksum();
}
