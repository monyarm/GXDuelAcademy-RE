#include "global.h"
#include "structs/SysState.h"

struct SST {
    u8 pad[0x1F2];
    u16 lo6 : 6;
    u16 idx : 8;
    u16 hi2 : 2;
    u32 f6 : 6;
    u32 f8a : 8;
    u32 f8b : 8;
    u32 rest : 10;
};

extern struct SST SysState_ asm("SysState");
extern u32 D_097EFA38[];

s32 CallFunctionBxR0(s32 a);

s32 F_080B81BC(void) {
    u32 v;
    v = D_097EFA38[SysState_.idx];
    if (v != 0) {
        if ((CallFunctionBxR0(v) << 16) != 0) {
            SysState_.idx++;
            SysState_.hi2 = 0;
            SysState_.f6 = 0;
            SysState_.f8a = 0;
            SysState_.f8b = 0;
        }
        return 0;
    }
    return 1;
}
