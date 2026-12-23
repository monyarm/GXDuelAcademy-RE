#include "global.h"
#include "structs/CardListScreen.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);
void F_080AD820(void);

/* darkens the rows of the opened pack's list but the one the cursor is on */
void F_080D4984(void) {
    u16 *cell = CardListScreen.bg_maps[2][0];
    s32 y, x;

    REG_BLDCNT = 0x3F41;
    REG_BLDALPHA = 0xA06;
    cell += 4 * 32;
    for (y = 0; y < 10; y++) {
        FastClearMemory(cell, 8 * 2);
        cell += 8;
        for (x = 0; x < 21; x++) {
            if (y >= CardListScreen.scroll[CardListData.unk_E188_15].cursor * 2 &&
                y < (CardListScreen.scroll[CardListData.unk_E188_15].cursor + 1) * 2)
                *cell = 0;
            else *cell = 2;
            cell++;
        }
        cell += 3;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = F_080AD820;
}
