#include "global.h"
#include "game/gfx.h"

extern const u8 ui_pda_progress_bar[], ui_pda_progress_bar_pal[];
void FastClearMemory(void *dst, u32 size);
void ShowLayer(u32 layer);
void UpdateLayers(void);

/* a tile of color 1, behind the bar */
#define PROGRESS_TILE 0x1E6

static inline u16 *Cell(u16 x, u16 y) {
    return BG_MAP_CELL(1, 0, 0) + y * 32 + x;
}

void ShowMailProgressBar(void) {
    u16 *tile;
    s32 i;

    for (i = 0; i <= 8; i++) {
        tile = Cell(2, i + 4);
        FastClearMemory(tile, 22);
    }
    tile = (u16 *)BG_TILE_ADDRESS(1, PROGRESS_TILE);
    for (i = 0; i < 16; i++) tile[i] = 0x1111;
    for (i = 0; i <= 8; i++) *Cell(i + 3, 14) = MAP_TILE(PROGRESS_TILE, 12);
    LoadDataInWordChuncks(OBJ_PALETTE(9), ui_pda_progress_bar_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x31F), ui_pda_progress_bar, 8, 1);
    ShowLayer(0);
    REG_DISPCNT |= DISPCNT_BG1;
    UpdateLayers();
}
