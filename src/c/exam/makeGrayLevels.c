#include "global.h"

/* `count` colors in gray, at `level` sixteenths of their brightness */
void MakeGrayLevels(u16 *dst, const u16 *src, u32 count, u32 level) {
    u32 i;

    for (i = 0; i < count; i++) {
        *dst = ((*src & 31) * 76 + (*src >> 5 & 31) * 150 + (*src >> 10 & 31) * 29) >> 8;
        *dst = *dst * level / 16;
        src++;
        dst++;
    }
}
