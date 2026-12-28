#include "global.h"

s32 ParseDecimalDigits(u32 text, u32 digits) {
    u8 *p;
    s32 place;
    s32 value;
    s32 remaining;
    value = 1;
    remaining = digits;
    p = (u8 *)(text + (digits - value));
    value = 0;
    place = 1;
    while (remaining != 0) {
        value = value + (((*p) - 48) * place);
        place = place * 10;
        remaining = remaining - 1;
        p = p - 1;
    }

    return value;
}
