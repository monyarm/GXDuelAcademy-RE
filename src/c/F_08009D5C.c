#include "global.h"

extern u8 SaveData;

s32 F_08009D5C(void) {
    return (u16)F_080E25BC(((u32)(SaveData << 27) >> 30) + 1);
}
