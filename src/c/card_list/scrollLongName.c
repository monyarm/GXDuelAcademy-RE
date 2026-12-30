#include "global.h"
#include "game/card_list_tiles.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyCardListMaps(void);

void ScrollLongName(void) {
    s32 i;
    u16 *map;

    if (CardListScreen.scroll[0].drawing_names || CardListScreen.scroll[1].drawing_names) return;
    if (!CardListScreen.name_scrolls) return;
    CardListScreen.name_scroll++;
    if (CardListScreen.name_scroll >= CardListScreen.name_width * 8) {
        map = BG_MAP_CELL(2, 6, 16);
        for (i = 6; i > 0; i--) {
            map[-i] = 0;
            map[32 - i] = 0;
        }
        for (i = 0; i < 25; i++) {
            map[i] = i + CHOSEN_NAME_TILE;
            map[i + 32] = i + CHOSEN_NAME_LOWER;
        }
        CardListScreen.name_scroll = 0;
        for (i = 6; i > 0; i--) {
            CardListScreen.bg_maps[2][0][16 * 32 + 6 - i] = 0;
            CardListScreen.bg_maps[2][0][17 * 32 + 6 - i] = 0;
        }
        for (i = 0; i < 25; i++) {
            CardListScreen.bg_maps[2][0][16 * 32 + i + 6] = i + CHOSEN_NAME_TILE;
            CardListScreen.bg_maps[2][0][17 * 32 + i + 6] = i + CHOSEN_NAME_LOWER;
        }
    } else if (CardListScreen.name_scroll / 8 != CardListScreen.name_column) {
        u16 at;
        u16 column;

        CardListScreen.name_column = CardListScreen.name_scroll / 8;
        column = CardListScreen.name_column + 25;
        at = (column + 16 * 32 + 6) & 31;
        at |= 16 * 32;
        column %= CardListScreen.name_width;
        CardListScreen.bg_maps[2][0][at] = column + CHOSEN_NAME_TILE;
        CardListScreen.bg_maps[2][0][at + 32] = column + CHOSEN_NAME_LOWER;
        if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
    }
}
