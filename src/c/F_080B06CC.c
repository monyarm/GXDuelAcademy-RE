#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080B06CC(void) {
    F_080B9598();
    if (F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
