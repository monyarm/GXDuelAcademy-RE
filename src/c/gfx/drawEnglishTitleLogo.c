#include "global.h"
#include "game/gfx.h"

extern const u8 bg_title_logo_en[], bg_title_castle[];
extern const u16 bg_title_logo_en_pal_0[], bg_title_logo_en_map_0[], bg_title_logo_en_map_1[],
    bg_title_castle_map_0[];
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);

/* the logo's tiles follow the scenery's */
#define LOGO_TILE   200
#define LOGO_TILES  (REGION_JP ? 261 : 270)
#define SCREEN_SIZE (30 | 20 << 8)

void DrawEnglishTitleLogo(void) {
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, LOGO_TILE), bg_title_logo_en, LOGO_TILES * 32);
    LoadDataInWordChuncks(BG_PALETTE(6), bg_title_logo_en_pal_0, 128);
    CopyScreenMap(BG_MAP(27), bg_title_logo_en_map_0, SCREEN_SIZE, 0, LOGO_TILE - 1);
    CopyScreenMap(BG_MAP(26), bg_title_logo_en_map_1, SCREEN_SIZE, 0, LOGO_TILE - 1);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(0, LOGO_TILE + LOGO_TILES), bg_title_castle, 300 * 32);
    CopyScreenMap(BG_MAP(29), bg_title_castle_map_0, SCREEN_SIZE, 0, LOGO_TILE + LOGO_TILES - 1);
}
