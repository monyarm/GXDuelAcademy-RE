#include "global.h"
#include "structs/ScreenWork.h"

void CallsFastClearMemory(void *dst, s32 size);
void F_080BD394(void *a, void *b, s32 c, s32 d, s32 e, s32 f);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 RoomDialog[];

void F_080A17A8(void) {
    CallsFastClearMemory(RoomDialog, 0x1A8);
    F_080BD394(RoomDialog + 8, ScreenWork_, 0, 0x40, 0, 0xF);
    ((u16 *)RoomDialog)[0] = 0;
    ((u16 *)RoomDialog)[1] = 0;
}
