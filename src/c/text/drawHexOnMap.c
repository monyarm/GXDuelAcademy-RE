#include "global.h"
#include "structs/TextState.h"

#define POS(x, y) ((u8)(x) | (y) << 8)
extern const u32 font_desc_width[2][2];
void DrawAsciiGlyphOnMap(u16 a0, u16 position, void *map, u32 letter);

/* draws a number in hexadecimal, its last digit at `position` */
void DrawHexOnMap(u16 a0, u16 position, void *map, u16 value) {
    s32 width = font_desc_width[1][TextState.large];
    s32 x = (u8)position;
    s32 y = position >> 8;

    do {
        s32 digit = value & 15;

        if (digit <= 9) DrawAsciiGlyphOnMap(a0, POS(x, y), map, digit + '0');
        else DrawAsciiGlyphOnMap(a0, POS(x, y), map, digit - 10 + 'A');
        x -= width;
        value >>= 4;
    } while (value);
}

void F_080DEE64(void) {
    s32 i;

    for (i = 7; i >= 0; i--);
}
