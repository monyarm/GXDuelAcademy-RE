#include "global.h"
/* the scroll offsets, line by line, of rows that slide in one after the other */
void SlideInRows(u16 first, u16 count, u16 time, u16 *offsets) {
    s32 row, line;

    for (row = 0; row < count; row++) {
        u16 top = (first + row * 3) * 8;
        u16 offset;

        if (time < row * 8) offset = 0x110;
        else if (time > row * 8 + 20) offset = 0;
        else offset = (time - row * 8) * 12 + 0x110;
        for (line = 0; line < 24; line++) offsets[top + line] = offset;
    }
}
