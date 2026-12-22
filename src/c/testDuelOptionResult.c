#include "global.h"
extern u8 UnkRam_02020630[];
struct O
{
    u32 pad[210];
    u32 bits;
};
u32 TestDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) <= 19) {
        v = a0 - 0xEC00;
        return (((struct O *)UnkRam_02020630)->bits & (1 << v)) != 0;
    }
    return 0;
}
