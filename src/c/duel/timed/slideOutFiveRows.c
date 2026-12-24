#include "global.h"
/* the scroll offsets, line by line, of five rows that slide in one after the other; the chosen
   one stays */
void SlideOutFiveRows(u16 chosen, u16 time, u16 *offsets) {
    s32 row, line;

    for (row = 0; row < 5; row++) {
        u16 top = (row * 3 + 3) * 8;
        u16 offset;

        if (chosen == row) offset = 0;
        else if (time < row * 8) offset = 0x110;
        else if (time > row * 8 + 20) offset = 0;
        else offset = (time - row * 8) * 12 + 0x110;
        for (line = 0; line < 24; line++) offsets[top + line] = offset;
    }
}
