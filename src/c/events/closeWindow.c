#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

/* closes the window around the middle of the screen; 1 once it is shut */
s32 F_080A16D4(void) {
    s32 width, dark;

    UnkRam_03002EC0.frames_left -= SAVE_ANIMATION_SPEED + 1;
    UnkRam_03002EC0.frames_left = UnkRam_03002EC0.frames_left < 0 ? 0 : UnkRam_03002EC0.frames_left;
    width = Div(UnkRam_03002EC0.frames_left * 120, 20);
    dark = Div(UnkRam_03002EC0.frames_left * 8, 20);
    REG_WIN0H = (u8)(width + 120) | (u8)(120 - width) << 8;
    REG_WIN0V = 0x88A0;
    REG_BLDY = dark;
    if (UnkRam_03002EC0.frames_left == 0) return 1;
    return 0;
}
