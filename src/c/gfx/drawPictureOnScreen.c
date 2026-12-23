#include "global.h"

u32 F_080DA3E4(u16 color, u16 tile, const u16 *picture, u32 block);

/* loads a tiled picture and draws its screen map at `place`; returns its tile count */
u16 DrawPictureOnScreen(u16 place, u16 color, u16 tile, const u16 *picture, u16 screen) {
    const u16 *tile_count = (const u16 *)((const u8 *)picture + 8 + picture[0] * 2);
    const u16 *map = (const u16 *)((const u8 *)picture + 16 + picture[0] * 2 + *tile_count * 32);
    const u16 *src = map + 4;
    u16 i;

    F_080DA3E4(color, tile, picture, screen);
    for (i = 0; i < *map; i++) {
        u16 at = *src++;
        u16 entry = *src++;
        u16 x = at & 63;
        u16 *map_block;
        u16 y, cell;
        u32 flip;

        at &= 0xFF00;
        map_block = (u16 *)((u8 *)&VRAM + (screen >> 8) * 0x800);
        y = at >> 3;
        cell = x | y;
        flip = entry & 0xC00;
        if (x > 31) {
            map_block = (u16 *)((u8 *)&VRAM + 0x800 + (screen >> 8) * 0x800);
            y |= x - 32;
            cell = y;
        }
        cell += place;
        entry &= 0x3FF;
        map_block[cell] = flip | (entry + tile) | (color / 16) << 12;
    }
    return *tile_count;
}
