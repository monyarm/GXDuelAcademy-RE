#include "global.h"
#include "structs/RoomDialog.h"

s32 DialogUpdateAndCheckBusy(void);

void RunRoomDialogue(void) {
    if (RoomDialog.talking && DialogUpdateAndCheckBusy()) RoomDialog.talking = 0;
}
