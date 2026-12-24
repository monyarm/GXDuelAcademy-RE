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
    LoadDataInWordChuncks((u8 *)&VRAM + LOGO_TILE * 32, bg_title_logo_en, LOGO_TILES * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 192, bg_title_logo_en_pal_0, 128);
    CopyScreenMap((u8 *)&VRAM + 0xD800, bg_title_logo_en_map_0, SCREEN_SIZE, 0, LOGO_TILE - 1);
    CopyScreenMap((u8 *)&VRAM + 0xD000, bg_title_logo_en_map_1, SCREEN_SIZE, 0, LOGO_TILE - 1);
    LoadDataInWordChuncks((u8 *)&VRAM + (LOGO_TILE + LOGO_TILES) * 32, bg_title_castle, 300 * 32);
    CopyScreenMap((u8 *)&VRAM + 0xE800, bg_title_castle_map_0, SCREEN_SIZE, 0, LOGO_TILE + LOGO_TILES - 1);
}
