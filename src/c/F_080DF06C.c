#include "global.h"
#include "structs/TextState.h"

struct Off0
{
    u8 _pad0[15];
    u8 m15;
};
void F_080DF06C(u32 a0, u32 a1) {
    F_080DEE70(a0, a1);
    ((struct Off0 *)&TextState)->m15 = 128 | ((struct Off0 *)&TextState)->m15;
}
