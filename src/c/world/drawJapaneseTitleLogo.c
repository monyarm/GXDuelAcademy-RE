#include "global.h"
#include "sheets.h"

extern const u8 bg_title_logo_jp_pal_0[];
extern const u16 bg_title_logo_jp_map_0[], bg_title_logo_jp_map_1[];
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);

/* its two backgrounds and palettes 6..9 */
void DrawJapaneseTitleLogo(void) {
    LOAD_TILES(BG_TILE_ADDRESS(0, 0xC8), bg_title_logo_jp);
    CopyScreenMap(BG_MAP(27), bg_title_logo_jp_map_0, MAP_SIZE(30, 20), 0, 199);
    LOAD_PALETTES(BG_PALETTE(6), bg_title_logo_jp_pal_0, 4);
    CopyScreenMap(BG_MAP(26), bg_title_logo_jp_map_1, MAP_SIZE(30, 20), 0, 199);
}
