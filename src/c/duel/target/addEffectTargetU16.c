#include "global.h"

s32 AddEffectTarget(s32, u32);
void AddEffectTargetU16(s32 arg0, s32 arg1) {
    u32 temp_r4;
    temp_r4 = arg1;
    temp_r4 = temp_r4 << 0x10;
    do {
        AddEffectTarget(arg0, ((u32)(temp_r4 << 8)) >> 0x18);
    } while (0);
    AddEffectTarget(arg0, temp_r4 >> 0x18);
}
