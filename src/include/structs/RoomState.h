#ifndef ROOM_STATE_H
#define ROOM_STATE_H

#include "structs/SysState.h"

/* skeleton from tools/struct_skeleton.py; fields unk_<offset>[_<bit>] until named */
struct RoomState
{
    ScreenFunc next_screen; /* started instead of the next day if set (StartNameEntry) */
    u16 unk_4;
    u16 unk_6;
    u16 unk_8;
    u16 unk_A;
    const u16 *script; /* the next command of the running event */
    u16 unk_10;
    s16 wait_frames; /* EventWait, ShowBedtimeThought */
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
    u16 unk_144;
    u16 unk_146;
    u16 unk_148;
    u16 unk_14A;
    u8 unk_14C[2];
    u8 unk_14E;
    u8 unk_14F;
    void (*unk_150)(void); /* called each frame unless NULL (ScrollRoomBackgrounds) */
    u8 unk_154_0:1;
    u8 command_started:1; /* the running command has done its first frame */
    u8 script_jumped:1;   /* the command set script itself */
    u8 unk_154_3:1;       /* cleared by the background command */
    u8 unk_154_4:1;
    u8 unk_154_5:1;
    u8 unk_154_6:1;
    u8 unk_154_7:1;
    u8 unk_155;
    u8 unk_156[2];
}; /* size 0x158 (room code reads up to +0x155) */

extern struct RoomState RoomState;

#endif
