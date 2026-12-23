#include "global.h"
#include "characters.h"
#include "structs/SaveData.h"

/* the text (of the text pool) for Fontaine, by the player's rank */
s32 F_080CB50C(void) {
    s32 text = 0;
    u32 rank = SaveData.rank;
    u32 dorm = SaveData.dorm;

    if (!SaveData.characters[CHARACTER_FONTAINE].met) text = 0x135;
    if (text == 0) {
        if (dorm <= 1 && rank == 13) text = 0x22D;
        if (text == 0) {
            text = 0xBE;
            if (rank > 2) {
                text = 0xCA;
                if (rank <= 10) text = 0xC4;
            }
        }
    }
    return text;
}
