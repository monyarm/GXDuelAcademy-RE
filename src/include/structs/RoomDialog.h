#ifndef ROOM_DIALOG_H
#define ROOM_DIALOG_H

/* the dialogue window of the room */
struct RoomDialog
{
    s16 unk_0;
    s16 unk_2;
    s16 frames_left;  /* of the 10 the window opens or closes in */
    s16 shake_frames; /* left of the room shaking (ShakeRoom) */
    u8 unk_8[0x19C];
    u8 open:1;
    u8 unk_1A4_1:7;
    u8 unk_1A5[3];
};
ASSERT_SIZE(RoomDialog, 0x1A8);

extern struct RoomDialog RoomDialog;

#endif
