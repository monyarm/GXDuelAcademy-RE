#include "global.h"
#include "structs/TextState.h"

void SetTextPixel(s32 x, s32 y, s32 color) {
    u8 *pixels = TextState.pixels;
    s32 i = (x & 7) + (y & 7) * 8;
    i += ((x >> 3) + TextState.width * (y >> 3)) * 64;
    pixels[i] = color;
}
