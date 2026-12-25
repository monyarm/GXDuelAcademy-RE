#include "global.h"
#include "structs/MapArrows.h"

void MoveMapArrows(void);

/* or hides them (0) */
void ShowMapArrows(u16 shown) {
    u32 i;

    for (i = 0; i < 4; i++) {
        if (shown) {
            SHOW_SPRITE(MapArrows.sprites[i]);
            MoveMapArrows();
        } else {
            HIDE_SPRITE(MapArrows.sprites[i]);
        }
    }
}
