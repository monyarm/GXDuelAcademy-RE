#include "global.h"
#include "game/event.h"
#include "game/room.h"

#define COMMAND_IMMEDIATE 0x800 /* RoomScriptExecutor has run these */
#define NEXT_COMMAND      (const struct EventCommand *)RoomState.script

/* runs the commands of an event script that take time, one after another in the same frame until one has to
   wait; 1 when the script is over or another screen starts */
u32 RunEventScript(void) {
    u32 over = 0;
    u32 i;
    u16 result;
    const struct EventCommand *command;

    do {
        command = NEXT_COMMAND;
        while (command->opcode & COMMAND_IMMEDIATE) {
            RoomState.script += command->halfwords;
            command = NEXT_COMMAND;
        }
        result = RunEventCommand(command->opcode, (const u16 *)command + 1);
        if (command->opcode == COMMAND_END) over = 1;
        if (RoomState.next_screen != NULL) over = 1;
        if (!result) break;
        RoomState.command_started = 0;
        RoomState.work_cleared = 0;
        if (!over) {
            for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
        }
        if (RoomState.script_jumped) RoomState.script_jumped = 0;
        else RoomState.script += command->halfwords;
    } while (result == 1 && !over);
    return over;
}
