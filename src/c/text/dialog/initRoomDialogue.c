#include "global.h"
#include "structs/Dialogue.h"
#include "structs/ScreenWork.h"

void CallsFastClearMemory(void *dst, s32 size);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 RoomDialog[];

void InitRoomDialogue(void) {
    CallsFastClearMemory(RoomDialog, 0x1A8);
    InitDialogue((struct Dialogue *)(RoomDialog + 8), ScreenWork_, 0, 0x40, 0, 0xF);
    ((u16 *)RoomDialog)[0] = 0;
    ((u16 *)RoomDialog)[1] = 0;
}
