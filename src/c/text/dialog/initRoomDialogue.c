#include "global.h"
#include "structs/RoomDialog.h"
#include "structs/ScreenWork.h"
#include "structs/Dialogue.h"
#include "structs/ScreenWork.h"

void CallsFastClearMemory(void *dst, s32 size);

void InitRoomDialogue(void) {
    CallsFastClearMemory(&RoomDialog, sizeof(RoomDialog));
    InitDialogue(&RoomDialog.dialogue, &ScreenWork, 0, 0x40, 0, 0xF);
    RoomDialog.unk_0 = 0;
    RoomDialog.unk_2 = 0;
}
