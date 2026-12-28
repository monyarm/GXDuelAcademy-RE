#include "global.h"
#include "structs/SysState.h"
#include "structs/CardListScreen.h"
void CopyCardListMaps(void);
void ClearCardListTitles(void) {
    FastClearMemory(CardListScreen.bg_maps[1], 2 * 64);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
