#include "global.h"
#include "structs/ShopState.h"

void F_080D9938(u32 at, u32 width);

void F_080D9980(void) {
    u16 *map = (u16 *)((u8 *)&VRAM + 0x1A10);
    s32 row, col;

    for (row = 0; row < 2; row++) {
        for (col = 0; col < 20; col++) *map++ = 186;
        map += 32 - 20;
    }
    F_080D9938(83, 11);
    F_080D9938(151, 7);
    F_080D9938(264, ShopState.pack_names_width);
    F_080D9938(328, 18);
    F_080D9938(392, 8);
}
