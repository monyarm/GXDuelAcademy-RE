#include "global.h"
#include "structs/MapScreen.h"

s32 ScrollMapBg(void) {
    REG_BG0HOFS = WHOLE_PIXELS(MapScreen.x);
    REG_BG0VOFS = WHOLE_PIXELS(MapScreen.y);
    return WHOLE_PIXELS(MapScreen.y);
}
