#include "global.h"
#include "game/gfx.h"
#include "game/picture_8bpp.h"

u32 LoadPicture8bpp(u16 place, u16 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block) {
    PICTURE_8BPP_LOCALS(const vu16, u16);
    u16 i;

    for (i = 0; i < *tile_count * 32; i++) {
        u16 pixels = *tiles;

        if (pixels & 0xFF00) pixels += color << 8;
        if (pixels & 0xFF) pixels += color;
        *tiles_out++ = pixels;
        tiles++;
    }
    LoadDataInWordChuncks((u8 *)&PLTT + color * 2, picture + 8, scene[0] * 2);
    for (i = 0; i < *cell_count; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 x = at & 63;
        u8 *map;
        u16 y, cell;

        at &= 0xFF00;
        map = map_out;
        y = at >> 3;
        cell = x | y;

        /* a map 64 wide is two of 32 */
        if (x > 31) {
            map += 0x800;
            y |= x - 32;
            cell = y;
        }
        cell += place;
        ((u16 *)map)[cell] = (entry & 0xFFF) + tile / 2;
    }
    return *tile_count;
}
