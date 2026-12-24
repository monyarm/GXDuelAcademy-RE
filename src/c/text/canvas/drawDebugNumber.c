#include "global.h"

void DrawDebugCharacter(u8 c, s32 x, s32 y, u16 color);

/* draws a decimal number in the debug font; x is its last digit's */
void DrawDebugNumber(s32 x, s32 y, u16 color, s32 number) {
    do {
        DrawDebugCharacter(number % 10 + '0', x, y, color);
        x -= 8;
        number /= 10;
    } while (number != 0);
}

/* 1 where a pixel is not transparent */
#define PIXEL_BIT(pixel) ((pixel) & 1 | ((pixel) & 2) >> 1 | ((pixel) & 4) >> 2 | ((pixel) & 8) >> 3)

/* puts color 1 on a halfword of 4-bit tiles where the four pixels are not transparent; returns the halfword */
u16 F_080E099C(const u8 *pixels, u16 *out) {
    u32 result;
    u8 bit;

    bit = PIXEL_BIT(pixels[0]);
    result = (*out & ~(bit * 15)) | bit;
    pixels++;
    bit = PIXEL_BIT(pixels[0]);
    result = (result & ~(bit * 15 << 4)) | bit << 4;
    pixels++;
    bit = PIXEL_BIT(pixels[0]);
    result = (result & ~(bit * 15 << 8)) | bit << 8;
    pixels++;
    bit = PIXEL_BIT(pixels[0]);
    result = (result & ~(bit * 15 << 12)) | bit << 12;
    *out = result;
    return *out;
}
