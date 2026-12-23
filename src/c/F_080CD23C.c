#include "global.h"
#include "structs/SysState.h"

void F_080CD23C(void) {
    u32 i;

    SysState.unk_212 = 0;
    SysState.unk_214 = 0;
    for (i = 0; i < 4; i++) SysState.unk_216[i] = 0;
    SysState.unk_222_0 = 0;
    SysState.unk_222_1 = 0;
    SysState.unk_222_3 = 0;
    SysState.unk_222_4 = 0;
    SysState.unk_220 = 0xFFFF;
}
