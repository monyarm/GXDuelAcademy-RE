#include "global.h"

/* sets a pixel of an 8bpp picture in the 2D OBJ tiles */
void F_0808F2A4(s32 x, s32 y, u8 color, u16 tile) {
    u16 *pixels = (u16 *)((u8 *)&OBJ_VRAM + tile * 32);

    pixels = (u16 *)((u8 *)pixels + (y / 8) * 1024);
    pixels = (u16 *)((u8 *)pixels + (y - y / 8 * 8) * 8);
    pixels = (u16 *)((u8 *)pixels + (x / 8) * 64);
    pixels += x / 2 - x / 8 * 4;
    if (x & 1) *pixels = color << 8 | *(u8 *)pixels;
    else *pixels = (*pixels & 0xFF00) | color;
}
