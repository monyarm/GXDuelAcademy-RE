#include "global.h"
#include "structs/SysState.h"

struct SST {
    u8 pad[0x1F4];
    u16 lo6 : 6;
    u16 idx : 8;
    u16 hi2 : 2;
    u16 hi16 : 16;
};
extern struct SST SysState_ asm("SysState");

extern u32 D_097F0BB4[];

s32 CallFunctionBxR0(s32 a);

s32 F_080BB5C8(void) {
    u32 v;
    v = D_097F0BB4[SysState_.idx];
    if (v != 0) {
        if ((CallFunctionBxR0(v) << 16) != 0) {
            SysState_.idx++;
            *(u32 *)((u8 *)&SysState_ + 0x1F4) = *(u32 *)((u8 *)&SysState_ + 0x1F4) & 0xFFC03FFF;
        }
        return 0;
    }
    return 1;
}

s32 PopFormatStack(u32 *arg0, u16 *arg1);
