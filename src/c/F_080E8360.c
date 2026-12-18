#include "global.h"
#include "structs/SysState.h"

union U {
    struct {
        u8 pad[0x1F3];
        u16 lo6 : 6;
        u16 idx : 8;
        u16 hi2 : 2;
    } c;
    struct {
        u8 pad[0x1F4];
        u32 f6 : 6;
        u32 f8a : 8;
        u32 f8b : 8;
        u32 rest : 10;
    } f;
};

extern union U SysState_ asm("SysState");
extern u32 D_097FD654[];

s32 CallFunctionBxR0(s32 a);

s32 F_080E8360(void) {
    u32 v;
    v = D_097FD654[SysState_.c.idx];
    if (v != 0) {
        if ((CallFunctionBxR0(v) << 16) != 0) {
            SysState_.c.idx++;
            SysState_.f.f8a = 0;
            SysState_.f.f8b = 0;
        }
        return 0;
    }
    return 1;
}
