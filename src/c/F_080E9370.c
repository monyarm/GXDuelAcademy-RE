#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_080E9370(void) {
    return (u16)F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1);
}
