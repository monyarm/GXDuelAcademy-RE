#include "global.h"
#include "structs/MapCursor.h"

/* shows (1) or hides (0) the island map's cursor */
void ShowMapCursor(u16 shown) {
    u32 i;

    if (shown) {
        MapCursor.sprite->flags &= ~(3 << 8);
        return;
    }
    MapCursor.sprite->flags |= 2 << 8;
    for (i = 0; i < 4; i++) MapCursor.others[i]->flags |= 2 << 8;
}
