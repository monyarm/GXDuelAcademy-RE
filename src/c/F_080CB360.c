#include "global.h"
#include "flags.h"
#include "structs/SaveData.h"
u16 GetFlag(u32 flag);

/* text id: what a character says about the player's rank */
u32 F_080CB360(u32 character) {
    u32 text = 0;
    u32 rank = SaveData.rank;

    if (!SaveData.characters[5].met) text = 1;
    if (text == 0) {
        if (SaveData.week_day > 91 && SaveData.week_day % 7 == 6 && SaveData.period == 2 && character == 12 &&
            !GetFlag(FLAG_BEAT_OBELISK_QUEENS))
            text = 0x23D;
        if (text == 0) {
            text = 90;
            if (rank > 2) {
                text = 102;
                if (rank <= 10) text = 96;
            }
        }
    }
    return text;
}
