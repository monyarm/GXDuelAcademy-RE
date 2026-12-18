#include "global.h"
#include "structs/SysState.h"

extern u16 SysState_[] asm("SysState");

void F_080EB380(void *p) {
    u16 *base = SysState_;
    *(u32 *)(base + 0xE2) = (u32)p;
    CallsFastClearMemory(p, 0x84);
}
