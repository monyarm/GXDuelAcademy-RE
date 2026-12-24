#ifndef ROOM_STATE_H
#define ROOM_STATE_H

#include "structs/PdaMail.h"
#include "structs/SysState.h"

struct RoomState
{
    ScreenFunc next_screen; /* started instead of the next day if set (StartNameEntry) */
    u16 scroll_x;           /* of the background and the characters */
    u16 scroll_y;
    u16 unk_8;
    u16 unk_A;
    const u16 *script; /* the next command of the running event */
    u16 step;          /* of the script command that is running */
    s16 wait_frames;
    u16 counters[8]; /* of the running command, cleared before the next */
    u32 unk_24;
    u8 unk_28[6];
    u16 unk_2E;
    u8 unk_30[0xA];
    u16 unk_3A;
    u8 unk_3C[4];
    u32 unk_40;
    u8 unk_44[6];
    u16 unk_4A;
    u8 unk_4C[4];
    u16 unk_50;
    u16 unk_52;
    u16 unk_54;
    u16 unk_56;
    u16 unk_58;
    u16 unk_5A;
    u8 unk_5C[0x9C];
    u16 unk_F8;
    u8 unk_FA[0x46];
    /* 0x110.. overlaps MapScreen (0x03001930): the room and map screens share this work area */
    u32 unk_140;
    u16 previous_song; /* played before a menu; 0xFFFF: none */
    u16 unk_146;
    u16 unk_148;
    u16 mail_event; /* if not 0, new_mail arrives after the visit (ChooseMail) */
    struct NewMail new_mail;
    void (*unk_150)(void); /* called each frame unless NULL (ScrollRoomBackgrounds) */
    u8 unk_154_0:1;
    u8 command_started:1;   /* the running command has done its first frame */
    u8 script_jumped:1;     /* the command set script itself */
    u8 reload_background:1; /* a script ran since it was loaded */
    u8 unk_154_4:1;
    u8 unk_154_5:1;
    u8 unk_154_6:1;
    u8 unk_154_7:1;
    u8 unk_155_0:3;
    u8 unk_155_3:3;
    u8 name_entered:1; /* on the name entry screen (EventNameEntry) */
    u8 unk_155_7:1;
    u8 unk_156[2];
};
ASSERT_SIZE(RoomState, 0x158); /* room code reads up to +0x155 */

extern struct RoomState RoomState;

#endif
