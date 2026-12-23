#include "global.h"
#include "game/gfx.h"

extern const u8 ui_duel_small_icons[], ui_duel_lp_bar_a[], ui_duel_lp_bar_b[], ui_duel_bar_tile[];

#define VRAM_TILE(n) ((u8 *)&OBJ_VRAM + (n) * 32)

/* makes the frame of the Life Points, width x height tiles, in the OBJ tiles from one on */
void LoadLifePointsFrame(u8 width, u8 height, u16 tile) {
    s32 row, column;

    LoadTiles2D((u8 *)&OBJ_VRAM + 0x1680, ui_duel_small_icons, 4, 2);
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x2740, ui_duel_small_icons + 0x700, 1, 1);
    for (row = 0; row < height; row++) {
        for (column = 0; column < width; column++) {
            if (column == 0) {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile), ui_duel_lp_bar_a, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32), ui_duel_lp_bar_b + 0x40, 1, 1);
                else LoadTiles2D(VRAM_TILE(tile + row * 32), ui_duel_lp_bar_a + 0x80, 1, 1);
            } else if (column == width - 1) {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile + column), ui_duel_lp_bar_a + 0x40, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b + 0x80, 1, 1);
                else LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b, 1, 1);
            } else {
                if (row == 0) LoadTiles2D(VRAM_TILE(tile + column), ui_duel_lp_bar_a + 0x20, 1, 1);
                else if (row == height - 1)
                    LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_lp_bar_b + 0x60, 1, 1);
                else LoadTiles2D(VRAM_TILE(tile + row * 32 + column), ui_duel_bar_tile, 1, 1);
            }
        }
    }
}
