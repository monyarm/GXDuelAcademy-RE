#include "global.h"
#include "structs/SysState.h"

#include "global.h"

s32 F_080A55B0(); /* extern */
extern void *SysState__vp[] asm("SysState");

void F_080A65D8(void) {
    if (0x80 & (*(u8 *)((s8 *)(SysState__vp[119]) + (0x544)))) {
        F_080A55B0();
    }
}
