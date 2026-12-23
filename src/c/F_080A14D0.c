#include "global.h"
#include "structs/SaveData.h"
#include "gba/syscall.h"
#include "game/event.h"
#include "game/save.h"
#include "structs/RoomState.h"

s32 F_080A14D0(void) {
    UnkRam_03002EC0.frames_left -= SAVE_ANIMATION_SPEED + 1;
    UnkRam_03002EC0.frames_left = UnkRam_03002EC0.frames_left < 0 ? 0 : UnkRam_03002EC0.frames_left;
    RoomState.unk_6 = Div((20 - UnkRam_03002EC0.frames_left) * 24, 20);
    if (UnkRam_03002EC0.frames_left == 0) return 1;
    return 0;
}
