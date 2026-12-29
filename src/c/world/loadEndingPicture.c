#include "global.h"
#include "game/ending_picture.h"

void FastClearMemory(void *dst, s32 size);
void CpuFastSet(const void *, void *, u32);

u32 LoadEndingPicture(u16 place, u16 color, u16 tile, const u8 *picture, u16 blocks) {
    u16 map[32 * 32];
    const u16 *scene = (const u16 *)picture;
    const u16 *tile_count = (const u16 *)((const u8 *)picture + 8 + scene[0] * 2);
    const u8 *tiles = (const u8 *)picture + 16 + scene[0] * 2;
    u8 *tiles_out = BG_TILE_ADDRESS(LOW_BYTE(blocks), tile);
    const u16 *cell_count = (const u16 *)(tiles + *tile_count * 32);
    const u16 *cells = cell_count + 4;
    u16 i;

    FastClearMemory(map, sizeof(map));
    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 x = (at & 63) + 7;
        u16 row = ((at & 0xFF00) >> 8) + 2;
        u16 cell = x | row * BG_MAP_WIDTH;
        u32 flip = entry & 0xC00;

        cell += place;
        entry &= 0x3FF;
        *(map + cell) = flip | (entry + tile) | (color / 16) << 12;
    }
    CpuFastSet(picture + 8, BG_COLOR(color), scene[0] / 2);
    CpuFastSet(tiles, tiles_out, *tile_count * 16);
    CpuFastSet(map, BG_MAP(HIGH_BYTE(blocks)), sizeof(map) / 4);
    return *tile_count;
}
