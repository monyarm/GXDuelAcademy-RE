#include "global.h"

extern u8 BaseMemoryAddr;

s32 F_0808CBF4(void) {
    volatile u16 *v0;
    s32 v1;
    F_0808BE1C();
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) == 0) {
        v1 = 0;
    } else {
        *(u16 *)67108944 = 217;
        *(u16 *)67108948 = 8;
        v0 = (u16 *)(128 << 19);
        *v0 = *v0 | 224 << 8;
        v1 = 1;
    }
    return v1;
}
