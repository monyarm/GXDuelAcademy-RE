#include "global.h"
#include "game/bg.h"

void ClearMapRect(u32 block, u16 tile, u16 size) {
    u32 x = tile % 32;
    u32 y = tile / 32;
    u32 width = size % 32;
    u32 height = size / 32;

    for (; height != 0; y++, height--)
        FastClearMemory((u8 *)(y * 32 + (block * 0x800 + (x + (u32)&VRAM))), width);
}

void ClearTilesAt4000(u16 tile, u16 count) {
    FastClearMemory(BG_TILE_ADDRESS(1, tile), count * 32);
}
