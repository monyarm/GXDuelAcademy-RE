#include "global.h"
#include "structs/SysState.h"
#include "structs/CardListScreen.h"
void CopyCardListMaps(void);
void F_08085940(void) {
    FastClearMemory((u8 *)&CardListScreen + 0x800, 128);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
