#include "global.h"
#include "structs/MapMenu.h"

extern const u8 bg_title_logo_jp[], bg_title_logo_jp_pal_0[];
extern const u16 bg_title_logo_jp_map_0[], bg_title_logo_jp_map_1[];
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);

/* draws the Japanese title logo: its two backgrounds and palettes 6..9 */
void F_080E8BC8(void) {
    LoadDataInWordChuncks((u8 *)&VRAM + 0x1900, bg_title_logo_jp, 0x24E0);
    CopyScreenMap((u8 *)&VRAM + 0xD800, bg_title_logo_jp_map_0, 30 | 20 << 8, 0, 199);
    LoadDataInWordChuncks((u8 *)&PLTT + 0xC0, bg_title_logo_jp_pal_0, 128);
    CopyScreenMap((u8 *)&VRAM + 0xD000, bg_title_logo_jp_map_1, 30 | 20 << 8, 0, 199);
}
