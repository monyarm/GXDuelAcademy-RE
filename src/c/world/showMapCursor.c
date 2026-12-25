#include "global.h"
#include "structs/MapCursor.h"

/* or hides it (0) */
void ShowMapCursor(u16 shown) {
    u32 i;

    if (shown) {
        SHOW_SPRITE(MapCursor.sprite);
        return;
    }
    HIDE_SPRITE(MapCursor.sprite);
    for (i = 0; i < 4; i++) HIDE_SPRITE(MapCursor.arrows[i]);
}
