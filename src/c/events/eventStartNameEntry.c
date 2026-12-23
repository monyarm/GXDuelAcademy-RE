#include "global.h"
#include "structs/RoomState.h"

void RunNameEntry(void); /* the name-entry screen */

/* event opcode 32 */
s32 EventStartNameEntry(void) {
    if (!RoomState.command_started) RoomState.command_started = 1;
    RoomState.unk_0 = (u32)RunNameEntry;
    return 1;
}
