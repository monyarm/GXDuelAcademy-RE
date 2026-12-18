#include "global.h"
#include "structs/ScreenWork.h"

/* identical to F_080A1760 (matched), with its names changed by decompdecomp */
void CallsFastClearMemory(void *dst, s32 size);
void F_080BD394(void *a, void *b, s32 c, s32 d, s32 e, s32 f);
s32 DialogUpdateAndCheckBusy(void);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 UnkRam_030030D0[];

typedef struct {
    u8 pad[0x1A4];
    u8 f1A4;
} UnkRamT;

extern UnkRamT UnkRam_03002EC0_Base;

void F_080ED358(void) {
    REG_WININ = 0x3F3F;
    REG_WINOUT = 0x3F3F;
    REG_WIN0H = 0xF0;
    REG_WIN0V = 0xA0;
    REG_DISPCNT &= 0xDFFF;
    REG_BLDCNT = 0x3F3F;
    REG_BLDY = 0;
}

void F_080A1674(void);

void F_080A17A8(void);

void F_080A17E4(void);
