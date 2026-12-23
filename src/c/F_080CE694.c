#include "global.h"
#include "structs/SysState.h"
u32 F_080CE694(s32 script) {
    u32 a = 0, b = 0, c = 0;

    if (script == 0x1F0) {
        a = 3;
        b = 35;
        c = 2;
    }
    if (a != 0) {
        SysState.unk_222_6 = 1;
        SysState.unk_222_7 = a;
        SysState.unk_224_7 = b;
        SysState.unk_224_15 = (u16)c;
        return 1;
    }
    return 0;
}
