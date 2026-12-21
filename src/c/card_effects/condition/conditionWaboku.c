#include "global.h"
#include "structs/Duelist.h"

struct DuelistWabokuOverlay
{
    u8 pad[0x562E];
    u8 field;
};

s32 ConditionWaboku(u8 *a0) {
    u32 v = ((struct DuelistWabokuOverlay *)&Duelist)->field << 30;
    u32 p = (u32)(*a0 << 31);
    v >>= 31;
    p >>= 31;
    if (v == p) return 0;
    return 1;
}
