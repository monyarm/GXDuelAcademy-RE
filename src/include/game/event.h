#ifndef GAME_EVENT_H
#define GAME_EVENT_H

#include "structs/RoomState.h"

const u16 *GetEventScript(u32 script);
u16 GetFlag(u16 flag);

extern struct
{
    u8 unk_0[36];
    s16 result; /* of the last question or random number, for the switch command */
    s16 frames_left;
} UnkRam_03002EC0;

/* goes on with another script (its number) after this command */
#define EVENT_JUMP(number)                     \
    RoomState.script = GetEventScript(number); \
    RoomState.script_jumped = 1

/* how many cards pass a filter of the card list */
s32 F_080ABBF8(u32, u32, u32, u32, u32);

/* the goto command has three copies */
#define DEFINE_EVENT_GOTO(name) \
    s32 name(const u16 *args) { \
        EVENT_JUMP(args[0]);    \
        return 1;               \
    }

#endif
