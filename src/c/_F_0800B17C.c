#include "global.h"
#include "structs/DuelState.h"
s32 F_0808E2DC(s32);
void F_0800B17C(void) {
    u8 *p = (u8 *)&DuelState;
    u32 mask = 0x10;
    if (F_0808E2DC(*(u32 *)(p + 8) + 1) != 0) {
        p[1] &= ~mask;
    }
}
