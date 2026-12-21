#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/TimedDuelScreen.h"

s32 CallFunctionBxR0(void *);

extern u8 ScreenWork_[] asm("ScreenWork");
extern u8 __bss_end[];
extern u8 UnkRam_0202B038[];

typedef struct
{
    u8 unk[0x1C];
    u8 b0:3;
    u8 idx:3;
    u8 b1:2;
} TimedDuelScreen_t;
extern TimedDuelScreen_t TimedDuelScreen_ asm("TimedDuelScreen");
extern u32 D_097FD74C[];

s32 F_080EA480(void) {
    if (D_097FD74C[TimedDuelScreen_.idx] != 0) {
        if ((CallFunctionBxR0((void *)D_097FD74C[TimedDuelScreen_.idx]) << 16) != 0) {
            TimedDuelScreen_.idx++;
        }
        return 0;
    }
    return 1;
}
