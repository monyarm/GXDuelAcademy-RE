#include "global.h"
#include "structs/MapScreen.h"
/* the scroll position, in 1/16 pixels, which MapScreen has as bitfields */
extern struct
{
    s32 x, y;
} MapScreen_scroll asm("MapScreen");
extern struct
{
    u32 unk_0;
    s32 x, y;
} UnkRam_03002ED0;

/* scrolls the island map so that the cursor stays in the middle part of the screen */
void F_080ED3CC(void) {
    s32 left, top, value;

    left = UnkRam_03002ED0.x - MapScreen_scroll.x;
    if (left > 180 << 4) MapScreen_scroll.x = UnkRam_03002ED0.x - (180 << 4);
    else if (left < 60 << 4) MapScreen_scroll.x = UnkRam_03002ED0.x - (60 << 4);
    top = UnkRam_03002ED0.y - MapScreen_scroll.y;
    if (top > 120 << 4) MapScreen_scroll.y = UnkRam_03002ED0.y - (120 << 4);
    else if (top < 40 << 4) MapScreen_scroll.y = UnkRam_03002ED0.y - (40 << 4);
    value = MapScreen_scroll.x;
    if (value < 0) value = 0;
    if (value > 0x1100) value = 0x1100;
    MapScreen_scroll.x = value;
    value = MapScreen_scroll.y;
    if (value < 0) value = 0;
    if (value > 0x600) value = 0x600;
    MapScreen_scroll.y = value;
}
