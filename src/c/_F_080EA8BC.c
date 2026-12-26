#include "global.h"
#include "game/gfx.h"

void F_080EA8BC(u16 index) {
    u16 number = index + 1;
    u32 col = index & 3;
    u32 row = index / 4;
    u16 *cell;
    u32 rowOffset;
    u16 *p;
    s32 i;

    rowOffset = row * 192;
    cell = (u16 *)(col * 14);
    asm("add %0, %0, %1" : "+r"(cell) : "r"(rowOffset));
    cell = (u16 *)((u8 *)cell + 0x060009c2);
    cell[1] = MAP_TILE(12, 3);
    cell[2] = MAP_TILE(13, 3);
    p = cell + 5;
    for (i = 0; i < 3; i++) {
        *p = MAP_TILE(number % 10 + 2, 3);
        number /= 10;
        p--;
    }
}
