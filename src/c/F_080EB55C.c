#include "global.h"
#include "structs/SysState.h"

extern u16 SysState_[] asm("SysState");

void F_080EB55C(void) {
    u16 *base = SysState_;
    u32 *slot = (u32 *)(base + 0xE2);
    if (*slot != 0) {
        CallsFastClearMemory((void *)*slot, 0x84);
        *slot = 0;
    }
}
