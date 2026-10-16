#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_08009D5C(void) {
    return (u16)F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1);
}
