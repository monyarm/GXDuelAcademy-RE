#include "global.h"

extern u32 EventWork;

struct Off0
{
    u8 _pad0[38];
    u16 m38;
};
s32 F_080A14C4(void) {
    ((struct Off0 *)&EventWork)->m38 = 20;
    return 20;
}
