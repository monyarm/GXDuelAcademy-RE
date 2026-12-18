#include "global.h"
#include "structs/PlayerDuelData.h"

struct Elem0 { s32 field_0; u8 _pad0[11012]; };
s32 ConditionMeteorOfDestruction(u8 *a0) {
    struct Elem0 *p0;
    p0 = (struct Elem0 *)&PlayerDuelData;
    if ((u32)p0[1 - ((u32)(*a0 << 31) >> 31)].field_0 > 3000) {
        return 1;
    } else {
        return 0;
    }
}
