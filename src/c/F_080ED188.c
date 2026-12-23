#include "global.h"
#include "structs/SaveData.h"
extern struct
{
    u8 unk_0[0x20];
    s16 frames_left;
} UnkRam_03002F10;

/* slides a dark band over the map's top; 1 once it is there */
u32 F_080ED188(void) {
    u32 done = 0;
    s32 width, dark;

    UnkRam_03002F10.frames_left -= SAVE_ANIMATION_SPEED + 1;
    UnkRam_03002F10.frames_left = UnkRam_03002F10.frames_left < 0 ? 0 : UnkRam_03002F10.frames_left;
    width = 240 - Div(UnkRam_03002F10.frames_left * 240, 30);
    dark = 8 - Div(UnkRam_03002F10.frames_left * 8, 30);
    REG_WIN0H = (u8)width;
    REG_WIN0V = 0x1830;
    REG_BLDY = dark;
    if (UnkRam_03002F10.frames_left == 0) done = 1;
    return done;
}
