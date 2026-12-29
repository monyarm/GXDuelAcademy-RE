#include "global.h"
#include "game/text.h"

/* the last digit at x */
void DrawAsciiNumber(s32 x, s32 y, TextColor16 color, s32 number) {
    do {
        x -= DrawAsciiGlyph(number % 10 + '0', x, y, color);
        number /= 10;
    } while (number != 0);
}
