#include "global.h"

void ClearShopTextRow(u16 at, u16 width) {
    u32 n = width;
    u16 *p = (u16 *)(BG_TILE_ADDRESS(0, 128)) + at;

    while (n != 0) {
        p[0] = 186;
        p[32] = 186;
        p++;
        n--;
    }
}
