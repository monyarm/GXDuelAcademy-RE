#include "global.h"
#include "structs/SysState.h"
#include "structs/CardListScreen.h"
void F_080AD820(void);
void F_08085940(void) {
    FastClearMemory((u8 *)&CardListScreen + 0x800, 128);
    if (SysState.unk_1E4 == 0) SysState.unk_1E4 = (u32)F_080AD820 + 1;
}
