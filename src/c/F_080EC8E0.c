#include "global.h"
#include "structs/MapMenu.h"

void FreeSprite(struct ObjWindowPiece *sprite);

/* gives back the sprites of the map's menu */
void F_080EC8E0(void) {
    struct MapMenuEntry *entry = MapMenu;
    u32 i, j;

    for (i = 0; i < 7; entry++, i++)
        for (j = 0; j < 4; j++) FreeSprite(entry->sprites[j]);
}
