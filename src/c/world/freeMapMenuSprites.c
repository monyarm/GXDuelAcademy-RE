#include "global.h"
#include "structs/MapMenu.h"

void FreeSprite(struct ObjWindowPiece *sprite);

void FreeMapMenuSprites(void) {
    struct MapMenuEntry *entry = MapMenu;
    u32 i, j;

    for (i = 0; i < 7; entry++, i++)
        for (j = 0; j < 4; j++) FreeSprite(entry->sprites[j]);
}
