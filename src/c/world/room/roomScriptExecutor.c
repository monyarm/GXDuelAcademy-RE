#include "global.h"
#include "structs/RoomState.h"

extern void (*const table_17D6F98[])(const u16 *args);

struct EventCommand
{
    u16 opcode:12;
    u8 halfwords:4;
};

/* runs the commands of an event script that do not take time, up to the next one that does */
s32 RoomScriptExecutor(void) {
    const struct EventCommand *command = (const struct EventCommand *)RoomState.script;

    RoomState.reload_background = 1;
    while (command->opcode & 0x800) {
        table_17D6F98[command->opcode & 0x7FF]((const u16 *)command + 1);
        RoomState.script += command->halfwords;
        command = (const struct EventCommand *)RoomState.script;
    }
    return 1;
}
