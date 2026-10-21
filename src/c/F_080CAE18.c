#include "global.h"

s32 F_080CAE18(void) {
    *(u16 *)(128 << 19) = 0;
    BgResetOffsets();
    return 1;
}
