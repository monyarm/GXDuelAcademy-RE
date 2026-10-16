#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080E96D4(void) {
    F_080EB120();
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
