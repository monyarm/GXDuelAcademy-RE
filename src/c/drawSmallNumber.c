#include "global.h"
#include "game/gfx.h"

/* draws a number with small digits, from x to the left; three digits use narrower ones */
void DrawSmallNumber(u16 x, u16 y, u16 number) {
    s32 narrow = 0;

    if (number > 99) {
        narrow = 1;
        x += 2;
        y += 1;
    }
    for (;;) {
        u16 digit = number % 10;

        x = narrow + (u16)(x + 0xFFFB); /* x - 5 */
        AddOamEntry(x | y << 16, OBJ_8x8, (u16)((digit + narrow * 32 + 0x2CC) | 0x3800));
        number /= 10;
        if (number == 0) break;
    }
}
