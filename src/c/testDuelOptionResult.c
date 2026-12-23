#include "global.h"
extern u8 DuelEngine[];
struct O
{
    u32 pad[210];
    u32 bits;
};
u32 TestDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) <= 19) {
        v = a0 - 0xEC00;
        return (((struct O *)DuelEngine)->bits & (1 << v)) != 0;
    }
    return 0;
}
