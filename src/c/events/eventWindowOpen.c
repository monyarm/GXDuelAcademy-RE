#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/RoomState.h"
s32 Div(s32 a, s32 b);
void DialogFormatSetup(u32 a0, u32 position, u32 size);
void DialogSetTextAlignment(u32 alignment);
void F_0809C9FC(u32 size, u32 a1);

/* opens the dialogue window over 10 frames */
s32 EventWindowOpen(void) {
    if (!RoomState.command_started) {
        if (RoomDialog.open) goto done;
        RoomDialog.frames_left = 10;
        DialogFormatSetup(0, 0xB00, 0x91E);
        DialogSetTextAlignment(0);
        RoomDialog.open = 1;
        RoomState.command_started = 1;
    }
    if (RoomDialog.frames_left != 0) {
        s32 width, height;

        RoomDialog.frames_left--;
        width = Div((10 - RoomDialog.frames_left) * 30, 10);
        height = Div((10 - RoomDialog.frames_left) * 9, 10);
        F_0809C9FC((u16)width | height << 16, 0);
        return 0;
    }
done:
    return 1;
}
