#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"

s32 F_080CB470(void);

s32 F_080CB76C(void) {
    s32 r = 0;
    if (SaveData.characters[CHARACTER_DAMON].met == 0) r = 0x13C;
    if (r != 0) return r;
    if (SaveData.rank <= 2) r = 0x19F;
    else if (SaveData.rank <= 0xA) r = 0xFF;
    return r;
}

s32 F_080CB7B4(void);

s32 F_080CB800(void);
