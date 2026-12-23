#include "global.h"

/* the color of text number n of the palette, or three quarters of it for its shadow */
u16 GetTextColor(u16 number, u16 dark) {
    s32 r = 31, g = 31, b = 31;

    switch (number) {
        case 1:
            r = 31;
            g = 23;
            b = 0;
            break;
        case 2:
            r = 0;
            g = 31;
            b = 31;
            break;
        case 3:
            r = 0;
            g = 31;
            b = 31;
            break;
        case 4:
        case 5:
            r = 31;
            g = 1;
            b = 0;
            break;
        case 6:
        case 8:
            r = 0;
            g = 31;
            b = 31;
            break;
        case 7:
            r = 31;
            g = 0;
            b = 31;
            break;
    }
    if (dark) return (b * 3 / 4 & 31) << 10 | (g * 3 / 4 & 31) << 5 | (r * 3 / 4 & 31);
    return b << 10 | g << 5 | r;
}
