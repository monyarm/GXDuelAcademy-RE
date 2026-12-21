#include "global.h"
#include "structs/ScreenWork.h"

void CallsFastClearMemory(void *dst, s32 size);
void F_080BD394(void *a, void *b, s32 c, s32 d, s32 e, s32 f);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 UnkRam_030030D0[];

typedef struct
{
    u8 pad[0x1A4];
    u8 f1A4;
} UnkRamT;

extern UnkRamT UnkRam_03002EC0_Base;

void F_080A17A8(void) {
    CallsFastClearMemory(UnkRam_030030D0, 0x1A8);
    F_080BD394(UnkRam_030030D0 + 8, ScreenWork_, 0, 0x40, 0, 0xF);
    ((u16 *)UnkRam_030030D0)[0] = 0;
    ((u16 *)UnkRam_030030D0)[1] = 0;
}
