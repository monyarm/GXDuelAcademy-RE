// flags: -O2 -fvolatile
#include "global.h"
#include "structs/ScreenWork.h"

extern u32 IrqHandlerTable;

#include "global.h"

extern u8 UnkRam_02004CC8;

s32 F_080A94A0(s32);      /* extern */
s32 UpdateHeadChecksum(); /* extern */
extern s32 IrqHandlerTable__s32[] asm("IrqHandlerTable");
extern u8 ScreenWork__u8[] asm("ScreenWork");

s32 F_080A94DC(void) {
    if (!(1 & ScreenWork__u8[0])) {
        F_080A94A0(((u32)&UnkRam_02004CC8));
        UpdateHeadChecksum();
    }
    *(s16 *)&REG_IME = 0;
    REG_IE &= 0xFFFD;
    IrqHandlerTable__s32[1] = 0;
    *(s16 *)&REG_IME = 1;
    *(s16 *)&REG_DISPCNT = 0;
    return 1;
}
