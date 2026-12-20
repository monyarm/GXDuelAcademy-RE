#include "global.h"

s32 EffectJustDesserts(s32 arg0) {
    s32 temp_r2;

    temp_r2 = CountMonsters(1 - ((u32)((*(u8 *)((u8 *)arg0 + 0)) << 0x1F) >> 0x1F));
    if (!(8 & (*(u8 *)((u8 *)arg0 + 2))) && (temp_r2 > 0)) {
        InflictDamage(1 - ((u32)((*(u8 *)((u8 *)arg0 + 0)) << 0x1F) >> 0x1F), temp_r2 * 0x1F4);
    }
    return 0;
}
