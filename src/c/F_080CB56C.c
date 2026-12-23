#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the text (of the text pool) for Sartyr, by the player's rank */
s32 F_080CB56C(void) {
    s32 text = 0;
    struct SaveData *save = &SaveData;
    u32 rank = save->rank; /* not used, but needed to match */

    if (!save->characters[CHARACTER_SARTYR].met) text = 0x136;
    if (text == 0) {
        if (save->card_counts[5].unk_0_0 == 1 && save->card_counts[5].count == 0) text = 0x248;
        if (text == 0) {
            if (save->rank <= 2u) text = 210;
            else if (save->rank <= 10u) text = 216;
        }
    }
    return text;
}
