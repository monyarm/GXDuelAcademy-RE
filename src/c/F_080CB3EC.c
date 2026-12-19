#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"

s32 F_080CB314(void);

s32 F_080CB3EC(void) {
    s32 r = 0;
    u32 hi = SaveData.rank;

    if (SaveData.characters[CHARACTER_CHAZZ].met == 0) r = 0x131;
    if (r == 0) {
        r = 0x6E;
        if (hi > 2) {
            r = 0x7A;
            if (hi <= 0xA) r = 0x74;
        }
    }
    return r;
}

s32 F_080CB430(void);
