#include "global.h"
#include "structs/SysState.h"

void F_080AC4BC(u16 row);
void CopyCardListMaps(void);

void F_080AC5B4(void) {
    s32 i;

    for (i = 0; i < 8; i++) F_080AC4BC(i);
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
