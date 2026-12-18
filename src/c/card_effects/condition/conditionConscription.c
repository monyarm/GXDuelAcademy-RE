#include "global.h"
#include "structs/PlayerDuelData.h"

struct Elem0 { u8 _pad0[28]; u16 field_28; u8 _pad1[10986]; };
s32 ConditionConscription(u8 *a0, u32 a1) {
    s32 v0;
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&PlayerDuelData;
    if ((u32)(p0[1 - ((u32)(*a0 << 31) >> 31)].field_28 << 19) >> 25 != 0) {
        v0 = (u16)ConditionOnSummon(a0, a1);
    } else {
        v0 = 0;
    }
    return v0;
}
