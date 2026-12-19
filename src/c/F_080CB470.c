#include "global.h"
#include "structs/SaveData.h"

#include "global.h"

s32 F_080CB470(void) {
    u32 x = SaveData.rank;
    s32 r = 0x96;
    if (x > 2) {
        do {
            r = 0xA2;
        } while (0);
        if (x <= 0xA) r = 0x9C;
    }
    return r;
}

s32 F_080CB76C(void);

s32 F_080CB7B4(void);

s32 F_080CB800(void);
