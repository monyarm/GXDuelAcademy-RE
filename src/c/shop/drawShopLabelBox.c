#include "global.h"

void DrawShopLabelBox(u16 cell, u16 width) {
    u16 tile = 0x10AA;
    u16 *map = (u16 *)((u8 *)&VRAM + 0x1000);
    s32 i;

    map += cell;
    map[0] = tile;
    map[32] = tile + 3;
    map++;
    for (i = 0; i < width - 2; i++) {
        map[0] = tile + 1;
        map[32] = tile + 4;
        map++;
    }
    map[0] = tile + 2;
    map[32] = tile + 5;
}
