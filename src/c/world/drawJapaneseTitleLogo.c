#include "global.h"

extern const u8 bg_title_logo_jp[], bg_title_logo_jp_pal_0[];
extern const u16 bg_title_logo_jp_map_0[], bg_title_logo_jp_map_1[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);

/* its two backgrounds and palettes 6..9 */
void DrawJapaneseTitleLogo(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, 0xC8), bg_title_logo_jp, 0x24E0);
    CopyScreenMap(BG_MAP(27), bg_title_logo_jp_map_0, 30 | 20 << 8, 0, 199);
    LoadDataInWordChuncks(BG_PALETTE(6), bg_title_logo_jp_pal_0, 128);
    CopyScreenMap(BG_MAP(26), bg_title_logo_jp_map_1, 30 | 20 << 8, 0, 199);
}
