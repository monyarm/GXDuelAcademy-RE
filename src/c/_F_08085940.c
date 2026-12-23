#include "global.h"
#include "structs/SysState.h"
#include "structs/CardListScreen.h"
void F_080AD820(void);
void F_08085940(void) {
    FastClearMemory((u8 *)&CardListScreen + 0x800, 128);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = F_080AD820;
}
