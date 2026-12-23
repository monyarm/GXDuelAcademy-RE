#include "global.h"
#include "game/event.h"
#include "structs/SaveData.h"

/* opens the window from the middle of the screen; 1 once it is open */
s32 F_080A15E4(void) {
    s32 width, dark, shown;

    UnkRam_03002EC0.frames_left -= SAVE_ANIMATION_SPEED + 1;
    UnkRam_03002EC0.frames_left = UnkRam_03002EC0.frames_left < 0 ? 0 : UnkRam_03002EC0.frames_left;
    shown = 20 - UnkRam_03002EC0.frames_left;
    width = Div(shown * 120, 20);
    dark = Div(shown * 8, 20);
    REG_WIN0H = (u8)(width + 120) | (u8)(120 - width) << 8;
    REG_WIN0V = 0x88A0;
    REG_BLDY = dark;
    if (UnkRam_03002EC0.frames_left == 0) return 1;
    return 0;
}
