#include "global.h"
#include "structs/SaveData.h"

extern const u16 card_total_number;

/* all copies, or only the different cards */
u32 CountCollectedCards(u16 copies) {
    u32 total = 0;
    u16 cards = card_total_number;
    s32 left;
    const struct SaveCard *card;

    if (cards != 0) {
        card = SaveData.cards;
        left = cards;
        do {
            s32 count = LOW_BYTE(card->count);

            if (!copies && count > 0) count = 1;
            total += count;
            card++;
        } while (--left != 0);
    }
    return total;
}
