#include "global.h"
s32 CountCardInZones(u16, s32, u32, u32, s32, s32);
s32 F_08010C78(u32 a0, u16 a1, s32 a2, u32 a3) {
    return CountCardInZones(a1, a2, (u16)(1 << a0), 0x421, 135 << 1, 0);
}
