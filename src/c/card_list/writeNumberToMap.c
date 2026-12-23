#include "global.h"

/* writes a number of `digits` digits into a screen map; stars from 10000 on */
void WriteNumberToMap(u16 *map, u16 number, u16 digits, u16 show_zeros) {
    s32 i;
    u16 divisor = 1;

    if (number > 9999) {
        for (i = 0; i < digits - 1; i++) *map++ = 0;
        *map = 0x90A4;
        return;
    }
    for (i = 1; i < digits; i++) divisor *= 10;
    for (i = 0; i < digits; i++) {
        u16 digit = (u16)(number / divisor) % 10;

        if (digit != 0) show_zeros = 1;
        if (digit != 0 || i == digits - 1 || show_zeros) *map = (digit + 154) | 0x9000;
        else *map = show_zeros;
        map++;
        divisor /= 10;
    }
}
