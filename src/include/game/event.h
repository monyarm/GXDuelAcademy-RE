#ifndef GAME_EVENT_H
#define GAME_EVENT_H

#include "flags.h"
#include "event_commands.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"

const u16 *GetEventScript(u32 script);
u16 GetFlag(Flag16 flag);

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
extern struct CommandWork CommandWork;
#define CLEAR_COMMAND_WORK()                           \
    CommandWork.step = 0;                              \
    CommandWork.substep = 0;                           \
    for (i = 0; i < 8; i++) CommandWork.values[i] = 0; \
    RoomState.work_cleared = 1

u16 RunEventCommand(enum CommandId command, const u16 *args);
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

/* the first argument of the npc and npc_move events */
#define NPC_CHARACTER(arg) ((arg) & 0xFF)
#define NPC_PLACE(arg)     (HIGH_BYTE(arg) & 15)
#define NPC_LAYER(arg)     ((arg) >> 14) /* counted from 1 */
#define NPC_NEW_PLACE(arg) (HIGH_BYTE(arg) & 0x7F)
#define NPC_WAIT(arg)      ((arg) >> 15) /* the script goes on when the character is there */

/* the first argument of set_counter and of add_counter */
#define COUNTER_TO_SET(arg)    ((arg) & 0x3FFF)
#define COUNTER_KEEP(arg)      HAS_BIT(arg, 14) /* it goes on at 0 */
#define COUNTER_DAILY(arg)     ((arg) >> 15)    /* it counts down by the day */
#define COUNTER_TO_ADD_TO(arg) ((arg) & 0x7FFF)
#define COUNTER_ADDS(arg)      ((arg) >> 15) /* or it is taken from it */

/* the third and fourth argument of appointment */
#define APPOINTMENT_KIND(arg)      ((arg) >> 12)
#define APPOINTMENT_PERIOD(arg)    ((arg) >> 14)
#define APPOINTMENT_CHARACTER(arg) ((arg) >> 9 & 31)
#define APPOINTMENT_ROOM(arg)      ((arg) >> 4) /* and the bits above: SaveDay.room keeps five */
#define APPOINTMENT_BUSY(arg)      ((arg) & 15)

#endif
