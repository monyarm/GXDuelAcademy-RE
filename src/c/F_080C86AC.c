#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080C86AC(void) {
    F_080C6EF8();
    return (u16)F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1);
}
