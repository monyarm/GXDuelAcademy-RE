#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 UnkRam_0202B530;
extern u8 UnkRam_0202B560;
extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 SaveData[];

struct SS
{
    u8 pad[0x1D4];
    s32 f1D4;
};
extern struct SS SysState_ asm("SysState");

struct SB
{
    u8 pad[2];
    u8 lo:4;
    u8 hi:4;
};

void F_080A8164(u8 *arg0) {
    if (SysState_.f1D4 != 0) {
        *(u16 *)(arg0 + 0x0C) = (*(u16 *)(arg0 + 0x0C) & 0xFCFE) | 0x200;
        *(u16 *)(arg0 + 0x14) = 0x7F;
    }
}
