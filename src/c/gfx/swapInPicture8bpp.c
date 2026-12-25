#include "global.h"
#include "game/picture_8bpp.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, s32 size);

u32 SwapInPicture8bpp(u16 place, u32 color, u16 tile, const u8 *picture, u8 char_block, u8 screen_block) {
    u16 map[32 * 32];
    PICTURE_8BPP_LOCALS(const u8, u8);
    u16 i;

    FastClearMemory(map, sizeof(map));
    DRAW_PICTURE_CELLS(*cell_count);
    WAIT_FOR_VBLANK();
    CpuSet(picture + 10, BG_COLOR(1), CPU_SET_COUNT(scene[0] - 1));
    CpuFastSet(tiles, tiles_out, CPU_SET_COUNT(*tile_count * 64 / 4));
    CpuFastSet(map, map_out, sizeof(map) / 4);
    return *tile_count;
}
