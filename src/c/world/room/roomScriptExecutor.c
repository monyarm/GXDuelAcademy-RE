#include "global.h"
#include "game/room.h"
#include "structs/RoomState.h"

extern void (*const table_17D6F98[])(const u16 *args);

/* runs the commands of an event script that do not take time, up to the next one that does */
s32 RoomScriptExecutor(void) {
    const struct EventCommand *command = (const struct EventCommand *)RoomState.script;

    RoomState.reload_background = 1;
    while (command->opcode & ROOM_COMMAND_IMMEDIATE) {
        table_17D6F98[ROOM_COMMAND_INDEX(command->opcode)]((const u16 *)command + 1);
        RoomState.script += command->halfwords;
        command = (const struct EventCommand *)RoomState.script;
    }
    return 1;
}
