#include "global.h"
#include "game/text.h"

s32 DrawSjisGlyph(u16 character, s32 x, s32 y, u16 color);

/* draws a number in full-width digits, the last one at x */
void DrawSjisNumber(s32 x, s32 y, u16 color, s32 number) {
    do {
        x -= DrawSjisGlyph(number % 10 + 0x824F, x, y, color);
        number /= 10;
    } while (number != 0);
}
