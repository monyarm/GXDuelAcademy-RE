#include "global.h"
#include "structs/SaveData.h"
extern struct
{
    u8 unk_0[0x20];
    s16 frames_left;
} MapBand;

/* closes the bright band around the map's middle; 1 once it is gone */
u32 F_080ED2DC(void) {
    u32 done = 0;
    s32 height;
    u16 dark;

    MapBand.frames_left -= SAVE_ANIMATION_SPEED + 1;
    MapBand.frames_left = MapBand.frames_left < 0 ? 0 : MapBand.frames_left;
    height = Div(MapBand.frames_left * 12, 30);
    dark = 8;
    REG_WIN0H = 240;
    REG_WIN0V = (u8)(height + 36) | (u8)(36 - height) << 8;
    REG_BLDY = dark;
    if (MapBand.frames_left == 0) done = 1;
    return done;
}
