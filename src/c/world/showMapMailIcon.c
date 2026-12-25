#include "global.h"
#include "structs/MapBand.h"

/* or hides it (0) */
void ShowMapMailIcon(u16 shown) {
    if (!shown) HIDE_SPRITE(MapBand.icon);
    else SHOW_SPRITE(MapBand.icon);
}
