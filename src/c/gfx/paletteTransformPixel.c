#include "global.h"

/* adds to the second and fourth of 4 nibbles: the palette numbers of two 8bpp pixels */
u16 PaletteTransformPixel(u16 pixels, u8 add) {
    u8 second = (pixels & 0xF0) >> 4;
    u8 fourth = (pixels & 0xF000) >> 12;

    second += add;
    fourth += add;
    pixels &= 0x0F0F;
    pixels |= second << 4;
    pixels |= fourth << 12;
    return pixels;
}
