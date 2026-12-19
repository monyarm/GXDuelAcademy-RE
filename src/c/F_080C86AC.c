#include "global.h"

extern u8 SaveData;

s32 F_080C86AC(void) {
    F_080C6EF8();
    return (u16)F_080E25BC(((u32)(SaveData << 27) >> 30) + 1);
}
