#include "global.h"
#include "structs/DuelState.h"

struct Off0
{
    u8 _pad0[1];
    u8 m1;
    u8 _pad1[12];
    u8 m14;
    u8 m15;
};
u8 *F_0800A31C(void) {
    ((struct Off0 *)&DuelState)->m14 = 0;
    ((struct Off0 *)&DuelState)->m15 = 0;
    ((struct Off0 *)&DuelState)->m1 = 16 | ((struct Off0 *)&DuelState)->m1;
    return &DuelState;
}
