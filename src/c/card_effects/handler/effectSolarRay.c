#include "global.h"
#include "structs/TargetSelect.h"

s32 EffectSolarRay(s32 arg0) {
    s32 var_r4;
    s32 var_r6;
    u8 temp_r1;

    if (!(8 & (*(u8 *)((u8 *)arg0 + 2)))) {
        var_r6 = 0;
        var_r4 = 0;
        do {
            temp_r1 =
                TargetSelect.unk_0[0][var_r4 + (((u32)((*(u8 *)((u8 *)arg0 + 0)) << 0x1F) >> 0x1F) * 0xB)];
            if ((temp_r1 != 0xFF) && (CallCanTarget(arg0, (s32)temp_r1) != 0)) {
                var_r6 += 1;
            }
            var_r4 += 1;
        } while (var_r4 <= 4);
        if (var_r6 > 0) {
            InflictDamage(1 - ((u32)((*(u8 *)((u8 *)arg0 + 0)) << 0x1F) >> 0x1F), var_r6 * 0x258);
        }
    }
    return 0;
}
