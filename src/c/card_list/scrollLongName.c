#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyCardListMaps(void);

/* the tiles of the name's two rows */
#define FIRST_LINE  194
#define SECOND_LINE 258

void ScrollLongName(void) {
    s32 i;
    u16 *map;

    if (CardListScreen.scroll[0].drawing_names || CardListScreen.scroll[1].drawing_names) return;
    if (!CardListScreen.name_scrolls) return;
    CardListScreen.name_scroll++;
    if (CardListScreen.name_scroll >= CardListScreen.name_width * 8) {
        map = (u16 *)((u8 *)&VRAM + 0x140C);
        for (i = 6; i > 0; i--) {
            map[-i] = 0;
            map[32 - i] = 0;
        }
        for (i = 0; i < 25; i++) {
            map[i] = i + FIRST_LINE;
            map[i + 32] = i + SECOND_LINE;
        }
        CardListScreen.name_scroll = 0;
        for (i = 6; i > 0; i--) {
            CardListScreen.bg_maps[2][0][16 * 32 + 6 - i] = 0;
            CardListScreen.bg_maps[2][0][17 * 32 + 6 - i] = 0;
        }
        for (i = 0; i < 25; i++) {
            CardListScreen.bg_maps[2][0][16 * 32 + i + 6] = i + FIRST_LINE;
            CardListScreen.bg_maps[2][0][17 * 32 + i + 6] = i + SECOND_LINE;
        }
    } else if (CardListScreen.name_scroll / 8 != CardListScreen.name_column) {
        u16 at;
        u16 column;

        CardListScreen.name_column = CardListScreen.name_scroll / 8;
        column = CardListScreen.name_column + 25;
        at = (column + 16 * 32 + 6) & 31;
        at |= 16 * 32;
        column %= CardListScreen.name_width;
        CardListScreen.bg_maps[2][0][at] = column + FIRST_LINE;
        CardListScreen.bg_maps[2][0][at + 32] = column + SECOND_LINE;
        if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
    }
}
