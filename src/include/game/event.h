#ifndef GAME_EVENT_H
#define GAME_EVENT_H

#include "structs/EventWork.h"
#include "structs/RoomState.h"

const u16 *GetEventScript(u32 script);
u16 GetFlag(u16 flag);

/* goes on with another script (its number) after this command */
#define EVENT_JUMP(number)                     \
    RoomState.script = GetEventScript(number); \
    RoomState.script_jumped = 1

/* how many cards pass a filter of the card list */
s32 CountUnusedCards(u32, u32, u32, u32, u32);

/* the goto command has three copies */
#define DEFINE_EVENT_GOTO(name) \
    s32 name(const u16 *args) { \
        EVENT_JUMP(args[0]);    \
        return 1;               \
    }

#endif
