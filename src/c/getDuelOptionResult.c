#include "global.h"
extern u8 DuelEngine[];
struct O
{
    u8 pad[0x304];
    u16 arr[20];
};
u16 GetDuelOptionResult(u16 a0) {
    u32 v;
    if ((u16)(a0 - 0xEC00) <= 19) {
        v = a0 - 0xEC00;
        return ((struct O *)DuelEngine)->arr[v];
    }
    return 0xFFFF;
}
