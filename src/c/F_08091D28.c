#include "global.h"
#include "structs/SaveData.h"

s32 F_08091D28(void) {
    s32 v0;
    if (SaveData.unk_0_6 == 0) {
        v0 = (u16)F_08009EA0();
    } else {
        v0 = 1;
    }
    return v0;
}
