#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the text (of the text pool) for the character, by the player's rank */
s32 F_080CB724(void) {
    s32 text = 0;
    u32 rank = SaveData.rank; /* not used, but needed to match */

    if (!SaveData.characters[CHARACTER_DIMITRI].met) text = 0x13B;
    if (text == 0) {
        if (SaveData.rank <= 2u) text = 0x19A;
        else if (SaveData.rank <= 10u) text = 0xFA;
    }
    return text;
}
