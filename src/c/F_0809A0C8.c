#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"

#include "global.h"

s32 F_08006210(); /* extern */
s32 F_08093678(); /* extern */
extern u16 SysState__u16[] asm("SysState");
extern u16 DuelFieldState__u16[] asm("DuelFieldState");

u32 F_0809A0C8(void) {
    s32 temp_r1;
    u32 var_r4;

    var_r4 = 0;
    if (!(0x1FE & DuelFieldState__u16[0])) {
        F_08093678();
        temp_r1 = 3 & SysState__u16[164];
        var_r4 = (u32)((0 - temp_r1) | temp_r1) >> 0x1F;
    }
    F_08006210();
    return var_r4;
}
