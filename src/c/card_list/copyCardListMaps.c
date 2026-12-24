#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void F_080E1C9C(void *, void *, u32);

void CopyCardListMaps(void) {
    F_080E1C9C(&VRAM, CardListScreen.bg_maps[0], 0x800);
    F_080E1C9C((u8 *)&VRAM + 0x800, CardListScreen.bg_maps[1], 0x800);
    F_080E1C9C((u8 *)&VRAM + 0x1000, CardListScreen.bg_maps[2], 0x800);
    SysState.vblank_callback = NULL;
}
