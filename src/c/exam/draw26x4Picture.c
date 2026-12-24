#include "global.h"
void CallsFastClearMemory(void *dst, u32 size);

/* the screen map of a 26x4 tile picture in the middle of the screen */
void Draw26x4Picture(u32 picture) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x7800);
    u32 tile, x, y;

    REG_DISPCNT &= ~DISPCNT_BG2;
    tile = picture * 104 + 2;
    CallsFastClearMemory(map, 12 * 32);
    map += 12 * 32;
    for (y = 12; y <= 15; y++) {
        for (x = 0; x <= 1; x++) *map++ = 0;
        for (; x <= 27; x++) *map++ = tile++;
        for (; x <= 31; x++) *map++ = 0;
    }
    CallsFastClearMemory(map, 2 * 64);
}
