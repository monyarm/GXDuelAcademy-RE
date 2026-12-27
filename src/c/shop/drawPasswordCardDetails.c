#include "global.h"

void DrawPasswordCardFrame(u16);
void F_080D6688(u16);
void LoadAttributeIcon(u16);
void DrawPasswordCardName(u16);
void DrawCardLevelOrSubtype(u16);
void F_080D688C(u16);

void DrawPasswordCardDetails(u16 card) {
    u16 *map;
    u16 tile;
    s32 row, col;

    if (card == 0) return;
    DrawPasswordCardFrame(card);
    F_080D6688(card);
    LoadAttributeIcon(card);
    DrawPasswordCardName(card);
    DrawCardLevelOrSubtype(card);
    F_080D688C(card);
    map = BG_MAP_CELL(2, 0, 1);
    tile = 1;
    for (row = 0; row < 18; row++) {
        for (col = 0; col < 14; col++) *map++ = tile++;
        map += 32 - 14;
    }
}
