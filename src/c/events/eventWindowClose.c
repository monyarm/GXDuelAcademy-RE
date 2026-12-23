#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
s32 Div(s32 a, s32 b);
void F_0809C9FC(u32 size, u32 a1);

/* closes the dialogue window over 10 frames */
s32 EventWindowClose(void) {
    if (!RoomState.command_started) {
        if (!RoomDialog.open) goto done;
        RoomDialog.frames_left = 10;
        RoomState.command_started = 1;
    }
    if (RoomDialog.frames_left != 0) {
        s32 width, height;

        RoomDialog.frames_left--;
        width = Div(RoomDialog.frames_left * 30, 10);
        height = Div(RoomDialog.frames_left * 9, 10);
        F_0809C9FC(0x9001E, 1);
        F_0809C9FC((u16)width | height << 16, 0);
        return 0;
    }
    RoomDialog.open = 0;
done:
    return 1;
}
