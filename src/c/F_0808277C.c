#include "global.h"

s32 Random(void);

/* shows background 2 up to 3 pixels away from (x, y), at random */
void F_0808277C(s32 x, s32 y) {
    switch ((Random() % 2) << 1 | (Random() % 2)) {
        case 0:
            x += Random() % 4;
            y -= Random() % 4;
            break;
        case 2:
            x += Random() % 4;
            y -= Random() % 4;
            break;
        case 1:
        case 3:
            x -= Random() % 4;
            y -= Random() % 4;
            break;
    }
    REG_BG2HOFS = x;
    REG_BG2VOFS = y;
}
