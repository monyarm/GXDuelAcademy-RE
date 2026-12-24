#include "global.h"
#include "structs/MapScreen.h"

s32 ScrollMapBg(void) {
    REG_BG0HOFS = MapScreen.x >> 4;
    REG_BG0VOFS = MapScreen.y >> 4;
    return MapScreen.y >> 4;
}
