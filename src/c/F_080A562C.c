#include "global.h"
#include "structs/SysState.h"

#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((s8 *)(expr) + (offset)))

s32 F_080A562C(void) {
    u16 var_r5;
    u32 temp_r4;

    temp_r4 = SysState.unk_1DC;
    var_r5 = 0;
    if (M2C_FIELD(temp_r4, u16 *, 0x1C) != 0) {
        do {
            var_r5 = (u16) F_08001518(0, (s32) M2C_FIELD(temp_r4, u16 *, 0x1C), 1, 0, /* extra? */ M2C_FIELD(temp_r4, s32 *, 0x540));
        } while (var_r5 == 0);
    }
    F_08002024(0, 0x4C00D0);
    F_08001A08(0, 2);
    return (s32) var_r5;
}
