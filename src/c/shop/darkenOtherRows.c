#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
void CopyCardListMaps(void);

/* all but the one the cursor is on */
void DarkenOtherRows(void) {
    u16 *cell = CardListScreen.bg_maps[2][0];
    s32 y, x;

    REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDALPHA = BLDALPHA_BUILD(6, 10);
    cell += 4 * 32;
    for (y = 0; y < 10; y++) {
        FastClearMemory(cell, 8 * 2);
        cell += 8;
        for (x = 0; x < 21; x++) {
            if (y >= CardListScreen.scroll[CardListData.active_list].cursor * 2 &&
                y < (CardListScreen.scroll[CardListData.active_list].cursor + 1) * 2)
                *cell = 0;
            else *cell = 2;
            cell++;
        }
        cell += 3;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
