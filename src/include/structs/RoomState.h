#ifndef ROOM_STATE_H
#define ROOM_STATE_H

#include "game/room.h"

#include "structs/PdaMail.h"
#include "structs/Sprite.h"
#include "structs/SysState.h"

struct RoomState
{
    ScreenFunc next_screen; /* started instead of the next day if set (StartNameEntry) */
    u16 scroll_x;           /* of the background and the characters */
    u16 scroll_y;
    u16 frame_count;
    u16 unused_A;
    const u16 *script; /* the next command of the running event */
    u16 step;          /* of the script command that is running */
    s16 wait_frames;
    s16 counters[8]; /* of the running command, cleared before the next */
    /* the date's, or "You have mail": its icon and then the text. From 0x110 on this overlaps MapScreen
       (0x03001930): the room and map screens share this work area */
    struct Sprite *sprites[72];
    u16 previous_song;        /* played before a menu; 0xFFFF: none */
    RoomEndMessage16 message; /* the text that ends the visit (EndRoomVisit) */
    u16 menu;                 /* of room_menu_options */
    u16 mail_event;           /* if not 0, new_mail arrives after the visit (ChooseMail) */
    struct NewMail new_mail;
    void (*frame_callback)(void); /* or NULL */
    u8 step_started:1;            /* the running step has done its first frame */
    u8 command_started:1;         /* the running command has done its first frame */
    u8 script_jumped:1;           /* the command set script itself */
    u8 reload_background:1;       /* a script ran since it was loaded */
    u8 background_off:1;          /* another screen uses its place, as below */
    u8 npcs_off:1;
    u8 called_before:1; /* of a command that ends at the second call */
    u8 work_cleared:1;
    u8 return_step:3; /* of ReturnToRoom */
    u8 return_layer:3;
    u8 name_entered:1; /* on the name entry screen (EventNameEntry) */
    u8 unused_155_7:1;
    u8 unused_156[2];
};
ASSERT_SIZE(RoomState, 0x158); /* room code reads up to +0x155 */

extern struct RoomState RoomState;

#endif
