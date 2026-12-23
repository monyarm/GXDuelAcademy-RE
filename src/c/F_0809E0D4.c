#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"

s32 Mod(s32, s32);

/* shakes the room: frames * 100 + pixels (0: 40 frames, 16 pixels); 1 once it is over */
s32 F_0809E0D4(s32 shake) {
    s32 frames = Div(shake, 100);
    s32 distance = Mod(shake, 100);
    s32 offset;

    if (frames <= 0) frames = 40;
    if (distance <= 0) distance = 16;
    if (!RoomState.unk_154_6) {
        RoomState.unk_154_6 = 1;
        RoomDialog.shake_frames = frames;
    } else {
        s32 now;
        RoomDialog.shake_frames--;
        now = Div(RoomDialog.shake_frames * distance, frames);
        switch ((u32)Mod(RoomDialog.shake_frames, 4)) {
            case 1:
                offset = now;
                break;
            case 0:
            case 2:
                offset = 0;
                break;
            case 3:
                offset = -now;
                break;
        }
        RoomState.unk_6 = offset;
        if (RoomDialog.shake_frames == 0) {
            RoomState.unk_154_6 = 0;
            return 1;
        }
    }
    return 0;
}
