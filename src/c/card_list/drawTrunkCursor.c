#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyCardListMaps(void);

#define ROWS    10
#define COLUMNS 29
#define DARK    2 /* the tile that covers all but the cursor */
#define CURSOR  CardListScreen.scroll[CardListData.active_list].cursor

void DrawTrunkCursor(void) {
    u16 *map = CardListScreen.bg_maps[2][0];
    s32 row, column;

    REG_BLDCNT = BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG0) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
    REG_BLDALPHA = BLDALPHA_BUILD(6, 10);
    map += 4 * 32;
    for (row = 0; row < ROWS; row++) {
        for (column = 0; column < COLUMNS; column++) {
            if (row >= CURSOR * 2 && row < (CURSOR + 1) * 2) *map++ = 0;
            else *map++ = DARK;
        }
        map += 32 - COLUMNS;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
