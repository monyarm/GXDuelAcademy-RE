#include "global.h"
#include "structs/PlayerDuelData.h"

struct Elem0 { u8 _pad0[28]; s32 field_28; u8 _pad1[10984]; };
s32 ConditionFiendComedian(u8 *a0) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&PlayerDuelData;
    if ((u32)(p0[1 - ((u32)(*a0 << 31) >> 31)].field_28 << 12) >> 25 != 0) {
        return 1;
    } else {
        return 0;
    }
}
