#include "global.h"
#include "game/gfx.h"

/* draws a number with small digits, its last at x; `tenths`: with one digit after the point */
void DrawRecordNumber(u16 number, u16 x, u16 y, u16 tenths) {
    u16 digit;

    if (tenths) {
        digit = number % 10;

        x -= 8;
        AddOamEntry(POSITION(x, y), OBJ_8x16, OBJ_TILE(digit + 0x30E, 0, 8));
        x -= 8;
        AddOamEntry(POSITION(x, y), OBJ_8x16, OBJ_TILE(0x318, 0, 8));
        number /= 10;
    }
    do {
        digit = number % 10;

        x -= 8;
        AddOamEntry(POSITION(x, y), OBJ_8x16, OBJ_TILE(digit + 0x30E, 0, 8));
        number /= 10;
    } while (number != 0);
}
