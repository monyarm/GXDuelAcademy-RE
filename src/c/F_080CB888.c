#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the text (of the text pool) for the character, by the player's rank */
s32 F_080CB888(void) {
    s32 text = 0;
    u32 rank = SaveData.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_GERARD].met) text = 0x140;
    if (text == 0) {
        if (SaveData.rank <= 2u) text = 0x1AE;
        else if (SaveData.rank <= 10u) text = 0x120;
        else text = 0x1B8;
    }
    return text;
}
