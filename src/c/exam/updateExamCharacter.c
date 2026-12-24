#include "global.h"
#include "structs/SysState.h"

s32 UpdateLayers(); /* extern */
s32 F_080A7E04();   /* extern */
extern void *SysState__vp[] asm("SysState");

void UpdateExamCharacter(void) {
    if (1 & (*(u8 *)((s8 *)(SysState__vp[119]) + (0x544)))) {
        UpdateLayers();
        F_080A7E04();
    }
}
