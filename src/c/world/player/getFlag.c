#include "global.h"
#include "structs/SaveData.h"

u32 GetFlag(u32 a0) {
    u32 idx = a0 >> 4;
    u16 m = 1 << (a0 & 15);

    if (SaveData.flags[idx] & m) return 1;
    return 0;
}
