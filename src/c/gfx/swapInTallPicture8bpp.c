#include "global.h"
#include "game/picture_8bpp.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);

u32 SwapInTallPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block) {
    u16 map[0x400];
    PICTURE_8BPP_LOCALS(const u8, u8);
    u16 i;

    FastClearMemory(map, sizeof(map));
    DRAW_PICTURE_CELLS(540);
    WAIT_FOR_VBLANK();
    CpuFastSet(picture + 10, (u8 *)&PLTT + 2, ((u32)(scene[0] - 1) / 2) & 0x1FFFFF);
    *(vu16 *)&PLTT = 0;
    CpuFastSet(tiles, tiles_out, 0x18E0);
    CpuFastSet(map, map_out, sizeof(map) / 4);
    CpuFastSet(tiles, tiles_out, (*tile_count * 64 / 4) & 0x1FFFFF);
    map_out = (u8 *)&VRAM + 0xF000;
    for (i = 0; i < *cell_count - 540; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 x = at & 63;
        u16 row = ((at & 0xFF00) >> 8) - 20;
        u8 *out = map_out;
        u16 cell = x | row * 32;

        if (row > 20) {
            out += 0x800;
            row -= 20;
            x |= row * 32;
            cell = x;
        }
        cell += place;
        ((u16 *)out)[cell] = (entry & 0xFFF) + tile / 2;
    }
    return *tile_count;
}
