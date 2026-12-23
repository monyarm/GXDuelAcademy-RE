#include "global.h"

u8 *StrCat(u8 *dst, u8 *src);

/* appends a number in full-width digits */
void AppendFullWidthNumber(u8 *text, s32 number) {
    u16 digits[12];
    s32 i;
    s32 rest = number;
    u8 *dst = text;

    for (i = 0; i < 11; i++) digits[i] = 0x4F82; /* a full-width 0 */
    digits[11] = 0;
    i = 10;
    do {
        u8 digit = rest % 10 + 0x4F;

        digits[i] = (digit << 8) | 0x82;
        rest /= 10;
        i--;
    } while (rest > 0 && i > 0);
    StrCat(dst, (u8 *)digits + (i * 2 + 2));
}
