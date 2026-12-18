#include "global.h"
#include "structs/PlayerDuelData.h"

struct Elem0 { u8 _pad0[28]; u16 field_28; u8 _pad1[10986]; };
s32 ConditionLadyAssailantOfFlames(u8 *a0) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&PlayerDuelData;
    if ((u32)(p0[(u32)(*a0 << 31) >> 31].field_28 << 19) >> 25 <= 2) {
        return 0;
    } else {
        return 1;
    }
}
