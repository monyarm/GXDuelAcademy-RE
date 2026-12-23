#include "global.h"
extern u8 DuelEngine[];
struct O
{
    u32 pad[210];
    u32 bits;
};
void ClearDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) > 19) return;
    v = a0 - 0xEC00;
    ((struct O *)DuelEngine)->bits &= ~(1 << v);
}
