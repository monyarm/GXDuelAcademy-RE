#include "global.h"

extern u8 SaveData;

s32 F_080E9370(void) {
    return (u16)F_080E2634(((u32)(SaveData << 27) >> 30) + 1);
}
