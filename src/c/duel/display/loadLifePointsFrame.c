#include "global.h"
#include "game/duel_tiles.h"
#include "sheets.h"
#include "game/gfx.h"

#define VRAM_TILE(n) (OBJ_TILE_ADDRESS(n))

/* makes the frame of the Life Points, width x height tiles, in the OBJ tiles from one on */
void LoadLifePointsFrame(u8 width, u8 height, u16 tile) {
    s32 row, column;

    LOAD_SHEET(OBJ_TILE_ADDRESS(0xB4), ui_duel_small_icons);
    LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_BUBBLE_ARC),
                ui_duel_small_icons + 56 * 32 /* in ui_duel_arrow_parts */, 1, 1);
    for (row = 0; row < height; row++) {
        for (column = 0; column < width; column++) {
            if (column == 0) {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile), ui_duel_lp_bar_a, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32), ui_duel_lp_bar_b + 2 * 32, 1, 1);
                else LoadTiles2D(VRAM_TILE(tile + row * 32), ui_duel_lp_bar_a + 4 * 32, 1, 1);
            } else if (column == width - 1) {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile + column), ui_duel_lp_bar_a + 2 * 32, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b + 4 * 32, 1, 1);
                else LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b, 1, 1);
            } else {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile + column), ui_duel_lp_bar_a + 1 * 32, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b + 3 * 32, 1, 1);
                else LOAD_SHEET(VRAM_TILE(tile + row * 32 + column), ui_duel_bar_tile);
            }
        }
    }
}
