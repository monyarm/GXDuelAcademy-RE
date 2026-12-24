#include "global.h"
#include "structs/PackOpening.h"
#include "structs/SaveData.h"

/* cards opened just now count as well */
u16 GetCollectedPercent(u16 count, const u16 *cards) {
    u16 owned = 0;
    s32 i, j;

    if (count == 0) return 0;
    for (i = 0; i < count; i++) {
        u16 card = cards[i];
        u8 copies = SaveData.cards[card - 1].count;

        if (copies) owned++;
        else {
            for (j = 0; j < PackOpening.card_count; j++)
                if (PackOpening.cards[j].card == card) {
                    owned++;
                    break;
                }
        }
    }
    return owned * 100 / count;
}
