#include "global.h"

void SetCardListHighlightPalette(u16 on) {
    u16 *palette;

    on &= 1;
    palette = (u16 *)&PLTT;
    if (on) {
        palette[2] = 0x43F;
        palette[3] = 0x7826;
        palette[4] = 0x2BC2;
    } else {
        palette[2] = 0;
        palette[3] = 0;
        palette[4] = 0;
    }
}
