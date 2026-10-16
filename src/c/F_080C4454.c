#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080C4454(void) {
    *(u16 *)(128 << 19) = 65023 & *(u16 *)(128 << 19);
    FastClearMemory(224 << 19, 128 << 3, 128 << 19);
    if (F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
