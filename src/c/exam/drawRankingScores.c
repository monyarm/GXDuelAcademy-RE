#include "global.h"

void FastClearMemory(void *dst, u32 size);
void CopyMapToTallMap(u16 row, u16 size, u16 *map, const u16 *cells, u8 palette);
void DrawTilesOnTallMap(u16 row, u16 size, u16 *map, u16 tile);
extern const u16 bg_puzzle_map_2[];

/* draws the puzzle's window from `row` on */
void DrawRankingScores(u16 row) {
    s32 i;

    FastClearMemory(BG_TILE_ADDRESS(3, 192), 0x800);
    FastClearMemory(BG_TILE_ADDRESS(3, 320), 0x800);
    FastClearMemory(BG_TILE_ADDRESS(2, 448), 0x800);
    FastClearMemory(BG_TILE_ADDRESS(3, 64), 0x800);
    CopyMapToTallMap(row, 0x1420, (u16 *)BG_TILE_ADDRESS(3, 192), bg_puzzle_map_2, 1);
    DrawTilesOnTallMap(row + 4, 0x208, (u16 *)&VRAM[0xB806], 0x301);
    DrawTilesOnTallMap(row + 6, 0x218, (u16 *)&VRAM[0xB806], 0x311);
    for (i = 0; i < 4; i++) DrawTilesOnTallMap(row + 9 + i * 2, 0x206, (u16 *)&VRAM[0xB82A], 0x341 + i * 12);
    for (i = 0; i < 3; i++) DrawTilesOnTallMap(row + 11 + i * 2, 0x210, (u16 *)&VRAM[0xB806], 0x371 + i * 32);
}
