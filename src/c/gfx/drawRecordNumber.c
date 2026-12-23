#include "global.h"

void AddOamEntry(u32 position, u32 attr, u16 tile);

/* draws a number with small digits, its last at x; `tenths`: with one digit after the point */
void DrawRecordNumber(u16 number, u16 x, u16 y, u16 tenths) {
    u16 digit;

    if (tenths) {
        digit = number % 10;

        x -= 8;
        AddOamEntry(x | y << 16, 0x8000, (digit + 0x30E) | 0x8000);
        x -= 8;
        AddOamEntry(x | y << 16, 0x8000, 0x8318);
        number /= 10;
    }
    do {
        digit = number % 10;

        x -= 8;
        AddOamEntry(x | y << 16, 0x8000, (digit + 0x30E) | 0x8000);
        number /= 10;
    } while (number != 0);
}
