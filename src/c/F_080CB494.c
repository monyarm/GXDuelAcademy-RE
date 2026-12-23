#include "global.h"
#include "structs/SaveData.h"

/* text id: what a character says about the player's rank */
u32 F_080CB494(u32 character) {
    u32 text = 0;
    u32 rank = SaveData.rank;
    u32 dorm = SaveData.dorm;

    if (dorm == DORM_SLIFER && SaveData.card_counts[9].count > 2u && SaveData.card_counts[10].count > 2u &&
        SaveData.card_counts[11].count > 2u && SaveData.card_counts[12].count > 4u && character == 21)
        text = 0x262;
    if (text == 0) {
        text = 170;
        if (rank > 2) {
            text = 182;
            if (rank <= 10) text = 176;
        }
    }
    return text;
}
