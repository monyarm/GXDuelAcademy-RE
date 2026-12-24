#include "global.h"
#include "structs/SysState.h"

void DrawDeckListRow(u16 row);
void CopyCardListMaps(void);

void DrawDeckListRows(void) {
    s32 i;

    for (i = 0; i < 8; i++) DrawDeckListRow(i);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
