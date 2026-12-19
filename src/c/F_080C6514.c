#include "global.h"

s32 F_080C6514(void) {
    s32 v0;
    if (IsHeadChecksumValid() << 16 == 0) {
        v0 = 0;
    } else {
        WriteSaveData();
        v0 = 1;
    }
    return v0;
}
