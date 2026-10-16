#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_0808BB60(void) {
    s32 v0;
    F_0808973C();
    if (F_080E25BC(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v0 = 0;
    } else {
        BgResetOffsets();
        *(u16 *)(128 << 19) = 0;
        v0 = 1;
    }
    return v0;
}
