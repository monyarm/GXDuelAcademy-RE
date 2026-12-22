#include "global.h"
extern u8 UnkRam_02020630[];
struct O
{
    u8 pad[0x304];
    u16 arr[20];
};
u16 GetDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) <= 19) {
        v = a0 - 0xEC00;
        return ((struct O *)UnkRam_02020630)->arr[v];
    }
    return 0xFFFF;
}
