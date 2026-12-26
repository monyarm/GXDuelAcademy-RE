#include "global.h"
#include "structs/MapArrows.h"
#include "structs/MapScreen.h"

#define SHOW_ARROW(arrow, shown)                      \
    if (shown) SHOW_SPRITE(MapArrows.sprites[arrow]); \
    else HIDE_SPRITE(MapArrows.sprites[arrow])

/* the arrows at the sides the map goes on beyond the screen; they move 12 pixels outwards in 30 frames */
void MoveMapArrows(void) {
    s32 moved;

    SHOW_ARROW(0, WHOLE_PIXELS(MapScreen.y) > 0);
    SHOW_ARROW(1, WHOLE_PIXELS(MapScreen.y) < 96);
    SHOW_ARROW(2, WHOLE_PIXELS(MapScreen.x) > 0);
    SHOW_ARROW(3, WHOLE_PIXELS(MapScreen.x) < 272);
    if (++MapArrows.frame > 30) MapArrows.frame = 0;
    moved = Div(MapArrows.frame * 12, 30);
    MapArrows.sprites[0]->x = 120;
    MapArrows.sprites[0]->y = 16 - moved;
    MapArrows.sprites[1]->x = 120;
    MapArrows.sprites[1]->y = moved + 144;
    MapArrows.sprites[2]->x = 16 - moved;
    MapArrows.sprites[2]->y = 80;
    MapArrows.sprites[3]->x = moved + 224;
    MapArrows.sprites[3]->y = 80;
}
