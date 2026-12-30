#include "global.h"
#include "game/bg.h"
#include "game/card_list_tiles.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
void CopyCardListMaps(void);

/* puts it (25 x 2 tiles) on the one BG and takes it off the other */
void MoveCardNameToBg(void) {
    u16 *map;
    s32 i;

    if (CardListScreen.name_scrolls) {
        map = CardListScreen.bg_maps[2][0];
        FastClearMemory(CardListScreen.bg_maps[1][16], 2 * sizeof(CardListScreen.bg_maps[1][16]));
    } else {
        map = CardListScreen.bg_maps[1][0];
        FastClearMemory(CardListScreen.bg_maps[2][16], 2 * sizeof(CardListScreen.bg_maps[2][16]));
    }
    for (i = 0; i < 25; i++) {
        map[i + 16 * 32 + 6] = i + CHOSEN_NAME_TILE;
        map[i + 17 * 32 + 6] = i + CHOSEN_NAME_LOWER;
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
}
