#include "global.h"

/* writes a player's life points as map cells, right to left */
void DrawLifePoints(u8 player, u32 number) {
    u16 *map = (u16 *)&VRAM;
    s32 i;

    if (number > 99999) number = 99999;
    if (player == 1) map += 5;
    else map += 0x205;
    for (i = 0; i < 5; i++) {
        map[-i] = number % 10 + 2;
        number /= 10;
    }
}
