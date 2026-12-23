#include "global.h"

extern u8 SpecialWinScreen;
s32 F_08084104(void);
s32 F_080848FC(void);
s32 F_08082A04(void);

u16 F_080843F0(void) {
    u16 var_r1;
    s32 var_r0;
    s32 temp_r0;
    var_r1 = 0;
    temp_r0 = (u32)(SpecialWinScreen << 28) >> 28;
    switch (temp_r0) {
        case 0:
            var_r0 = F_08084104();
            break;
        case 1:
            var_r0 = F_080848FC();
            break;
        case 2:
            var_r0 = F_08082A04();
            break;
        default:
            goto done;
    }
    var_r1 = var_r0;
done:
    return var_r1;
}
