#include "global.h"

struct Elem0 { u8 _pad0[28]; u16 field_28; u8 _pad1[10986]; };
s32 F_08035244(u8 *a0, u32 a1) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&PlayerDuelData;
    if ((u32)(p0[(u32)(*a0 << 31) >> 31].field_28 << 19) >> 25 != 0) {
        if (EffectActivationGatekeeper(a0, a1) != 0) {
            if (CountEmptyFieldSlots((u32)(*a0 << 31) >> 31) != 0) return 1;
        }
    }
    return 0;
}
