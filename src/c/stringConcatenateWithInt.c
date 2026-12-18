#include "global.h"

u8 *F_080E1E20(u8 *dst, u8 *src);

/* Appends `value` to the string at `dst` in decimal (at most 11 digits). */
void StringConcatenateWithInt(void *dst, s32 value)
{
    u8 *out;
    s32 pos;
    u8 digits[12];

    out = dst;
    for (pos = 0; pos < 11; pos++)
        digits[pos] = '0';
    digits[11] = '\0';
    pos = 10;
    do {
        digits[pos] = value % 10 + '0';
        value /= 10;
        pos--;
    } while (value > 0 && pos > 0);
    F_080E1E20(out, &digits[pos + 1]);
}
