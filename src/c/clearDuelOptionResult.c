#include "global.h"
extern u8 UnkRam_02020630[];
struct O
{
    u32 pad[210];
    u32 bits;
};
void ClearDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) > 19) return;
    v = a0 - 0xEC00;
    ((struct O *)UnkRam_02020630)->bits &= ~(1 << v);
}
