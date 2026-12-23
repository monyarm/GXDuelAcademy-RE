#include "global.h"

void F_080D65DC(u16);
void F_080D6688(u16);
void F_080D6708(u16);
void F_080D677C(u16);
void DrawCardLevelOrSubtype(u16);
void F_080D688C(u16);

/* draws a card with its picture, icons and texts */
void F_080D6A70(u16 card) {
    u16 *map;
    u16 tile;
    s32 row, col;

    if (card == 0) return;
    F_080D65DC(card);
    F_080D6688(card);
    F_080D6708(card);
    F_080D677C(card);
    DrawCardLevelOrSubtype(card);
    F_080D688C(card);
    map = (u16 *)((u8 *)&VRAM + 0x1040);
    tile = 1;
    for (row = 0; row < 18; row++) {
        for (col = 0; col < 14; col++) *map++ = tile++;
        map += 32 - 14;
    }
}
