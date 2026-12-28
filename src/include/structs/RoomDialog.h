#ifndef ROOM_DIALOG_H
#define ROOM_DIALOG_H

#include "structs/Dialogue.h"

/* the dialogue window of the room */
struct RoomDialog
{
    u16 background_x; /* added to the room scroll for BG2 */
    u16 background_y;
    s16 frames_left;  /* of the 10 the window opens or closes in */
    s16 shake_frames; /* left of the room shaking (ShakeRoom) */
    struct Dialogue dialogue;
    u8 open:1;
    u8 talking:1; /* its dialogue runs */
    u8 unused_1A4_2:6;
    u8 unused_1A5[3];
};
ASSERT_SIZE(RoomDialog, 0x1A8);

extern struct RoomDialog RoomDialog;

#endif
