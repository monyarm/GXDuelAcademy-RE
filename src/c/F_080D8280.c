#include "global.h"

extern u8 SaveData;

s32 F_080D8280(void) {
    if (F_080E25BC(((u32)(SaveData << 27) >> 30) + 1) != 0) {
        return 1;
    } else {
        return 0;
    }
}
