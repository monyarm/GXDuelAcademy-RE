#include "global.h"

extern u8 SaveData;

s32 F_080C51C4(void) {
    if (F_080E2634(((u32)(SaveData << 27) >> 30) + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
