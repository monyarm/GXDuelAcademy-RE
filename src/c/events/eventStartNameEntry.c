#include "global.h"
#include "structs/RoomState.h"

void F_080A9534(void); /* the name-entry screen */

/* event opcode 32 */
s32 EventStartNameEntry(void) {
    if (!RoomState.command_started) RoomState.command_started = 1;
    RoomState.unk_0 = (u32)F_080A9534;
    return 1;
}
