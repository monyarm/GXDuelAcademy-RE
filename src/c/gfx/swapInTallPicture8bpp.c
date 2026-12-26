#include "global.h"
#include "game/picture_8bpp.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);

/* the 18 rows that fit; the ones below go to the next map */
#define CELLS_ON_SCREEN (SCREEN_WIDTH / 8 * 18)

u32 SwapInTallPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block) {
    u16 map[32 * 32];
    PICTURE_8BPP_LOCALS(const u8, u8);
    u16 i;

    FastClearMemory(map, sizeof(map));
    DRAW_PICTURE_CELLS(CELLS_ON_SCREEN);
    WAIT_FOR_VBLANK();
    CpuFastSet(picture + 10, BG_COLOR(1), CPU_SET_COUNT((u32)(scene[0] - 1) / 2));
    *(vu16 *)&PLTT = 0;
    CpuFastSet(tiles, tiles_out, 0x18E0);
    CpuFastSet(map, map_out, sizeof(map) / 4);
    CpuFastSet(tiles, tiles_out, CPU_SET_COUNT(*tile_count * 64 / 4));
    map_out = BG_MAP(30);
    for (i = 0; i < *cell_count - CELLS_ON_SCREEN; i++) {
        u16 at = *cells++;
        u16 entry = *cells++;
        u16 x = CELL_COLUMN(at);
        u16 row = HIGH_BYTE(CELL_ROW(at)) - SCREEN_HEIGHT / 8;
        u8 *out = map_out;
        u16 cell = x | row * 32;

        if (row > SCREEN_HEIGHT / 8) {
            out += 0x800;
            row -= SCREEN_HEIGHT / 8;
            x |= row * 32;
            cell = x;
        }
        cell += place;
        ((u16 *)out)[cell] = CELL_TILE(entry) + tile / 2;
    }
    return *tile_count;
}
