#include "global.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyCardListMaps(void);

/* as stars in two rows of seven; the empty ones are those the chosen cards have */
void DrawStarsLeft(void) {
    u16 *map = CardListScreen.bg_maps[1][0];
    u32 cell;
    s32 i;

    map += 23;
    cell = 0x90A5;
    for (i = 0; i < 14; i++) {
        if (i == 7) map += 25;
        if (i >= CARDS_LEFT) cell = 0x92DC;
        if (i >= CardListParams.required_count) cell = 0;
        *map++ = cell;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
