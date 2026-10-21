#include "global.h"

s32 F_080DBB6C(void) {
    F_080E6E10();
    *(u16 *)(128 << 19) = 0;
    BgResetOffsets();
    return 1;
}
