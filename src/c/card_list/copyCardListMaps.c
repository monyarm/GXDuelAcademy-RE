#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyWords64(void *, void *, u32);

void CopyCardListMaps(void) {
    CopyWords64(&VRAM, CardListScreen.bg_maps[0], 0x800);
    CopyWords64(BG_MAP(1), CardListScreen.bg_maps[1], 0x800);
    CopyWords64(BG_MAP(2), CardListScreen.bg_maps[2], 0x800);
    SysState.vblank_callback = NULL;
}
