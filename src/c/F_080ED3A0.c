#include "global.h"
#include "structs/MapScreen.h"

s32 F_080ED3A0(void) {
    REG_BG0HOFS = *(s32 *)&MapScreen >> 4;
    REG_BG0VOFS = ((s32 *)&MapScreen)[1] >> 4;
    return ((s32 *)&MapScreen)[1] >> 4;
}
