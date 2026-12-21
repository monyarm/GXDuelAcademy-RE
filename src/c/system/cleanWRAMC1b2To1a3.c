#include "global.h"
#include "structs/SysState.h"

extern u16 SysState_[] asm("SysState");

void CleanWRAMC1b2To1a3(void) {
    u16 *p = SysState_;
    u16 zero = 0;
    s32 i = 0x0F;

    p += 0xB9;
    for (; i >= 0; i--) {
        *p-- = zero;
    }
}
