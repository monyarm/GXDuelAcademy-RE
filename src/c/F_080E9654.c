#include "global.h"

s32 GetFlag(s32);

s32 F_080E9654(void) {
    s32 new_var;
    new_var = GetFlag(0x51) << 0x10;
    if (new_var != 0) {
        return 0xB;
    }
    if ((GetFlag(0x50) << 0x10) == 0) {
        if (new_var) {
            return 7;
        } else {
            return 7;
        }
    }
    return 9;
}
