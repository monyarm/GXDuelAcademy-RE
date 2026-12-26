#include "global.h"
#include "sheets.h"

#include "game/gfx.h"

extern const struct SizedData *const *const location_bg_tiles_table[];
extern const struct SizedData *const *const location_bg_map_table[];
extern const u16 *const *const location_bg_palette_table[];

void LoadLocationBackground(u32 location, u32 period) {
    const struct SizedData *const *tiles = location_bg_tiles_table[location];
    const struct SizedData *const *maps = location_bg_map_table[location];
    const u16 *const *palettes = location_bg_palette_table[location];

    FastClearMemory(BG_TILE_ADDRESS(2, 0), 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(2, 1), tiles[period]->data, tiles[period]->size);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(0);
    LoadDataInWordChuncks((void *)&VRAM, maps[period]->data, maps[period]->size);
    CopyData(BG_PALETTE(0), palettes[period], 8 * 32);
    REG_BG3VOFS = 40;
    REG_BG3HOFS = 60;
    REG_DISPCNT |= DISPCNT_BG3;
}
