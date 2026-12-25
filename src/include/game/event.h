#ifndef GAME_EVENT_H
#define GAME_EVENT_H

#include "event_commands.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"

const u16 *GetEventScript(u32 script);
u16 GetFlag(u16 flag);

/* goes on with another script (its number) after this command */
#define EVENT_JUMP(number)                     \
    RoomState.script = GetEventScript(number); \
    RoomState.script_jumped = 1

/* what a command that runs screens or other commands uses of RoomState's place */
struct CommandWork
{
    u16 step;
    u16 substep;
    s16 values[8];
};
extern struct CommandWork CommandWork asm("NextScreen");
#define CLEAR_COMMAND_WORK()                           \
    CommandWork.step = 0;                              \
    CommandWork.substep = 0;                           \
    for (i = 0; i < 8; i++) CommandWork.values[i] = 0; \
    RoomState.work_cleared = 1

u16 RunEventCommand(u32 command, const u16 *args);
/* runs another command as a part of one, and clears its counters at the end; 1 then */
u16 RunSubCommand(u32 command, const u16 *args);

/* how many cards pass a filter of the card list */
s32 CountUnusedCards(u32, u32, u32, u32, u32);

/* the goto command has three copies */
#define DEFINE_EVENT_GOTO(name) \
    s32 name(const u16 *args) { \
        EVENT_JUMP(args[0]);    \
        return 1;               \
    }

#endif
