#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void DrawCardListGroupIcon(void) {
    if (!CardListScreen.no_groups) AddOamEntry(SCREEN_POSITION(200, 16), OBJ_16x16, OBJ_TILE(0x2D6, 2, 2));
}
