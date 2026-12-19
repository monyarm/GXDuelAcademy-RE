#include "global.h"
#include "structs/SaveData.h"

s32 F_080CB800(void) {
    u8 new_var;
    s32 r;
    if (SaveData.rank <= 2) {
        r = 0x109;
        return r;
    }
    new_var = SaveData.rank;
    r = 0x113;
    if (new_var <= 0xA) {
        r -= 5;
    }
    return r;
}
