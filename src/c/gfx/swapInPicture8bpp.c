#include "global.h"
#include "game/picture_8bpp.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);

u32 SwapInPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block) {
    u16 map[0x400];
    PICTURE_8BPP_LOCALS(const u8, u8);
    u16 i;

    FastClearMemory(map, sizeof(map));
    DRAW_PICTURE_CELLS(*cell_count);
    WAIT_FOR_VBLANK();
    CpuSet(picture + 10, (u8 *)&PLTT + 2, (scene[0] - 1) & 0x1FFFFF);
    CpuFastSet(tiles, tiles_out, (*tile_count * 64 / 4) & 0x1FFFFF);
    CpuFastSet(map, map_out, sizeof(map) / 4);
    return *tile_count;
}
