#include "global.h"
#include "game/text.h"

s32 DrawAsciiGlyph(u8 character, s32 x, s32 y, u16 color);

/* draws a number in half-width digits, the last one at x */
void DrawAsciiNumber(s32 x, s32 y, u16 color, s32 number) {
    do {
        x -= DrawAsciiGlyph(number % 10 + '0', x, y, color);
        number /= 10;
    } while (number != 0);
}
