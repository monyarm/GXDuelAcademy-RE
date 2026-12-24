#include "global.h"
#include "structs/PackOpening.h"

/* the map of a card's picture in the pack's list (a set of 54 tiles; the one not shown now) */
void MapPackCardPicture(u16 place) {
    s32 set = (u16)(PackOpening.picture_set + 1) & 1;
    u16 tile = 0x14F + set * 54;
    u16 *map = (u16 *)((u8 *)&VRAM + 0x1800);
    s32 row, column;
    u16 left = (u16)PackOpening.scroll_x / 8;

    left = ((place - 1) * 6 + 32 - left) % 32;
    for (row = 0; row <= 8; row++) {
        for (column = 0; column <= 5; column++) map[(u16)((left + column + 32) % 32)] = tile++;
        map += 32;
    }
    PackOpening.picture_set = set;
}
