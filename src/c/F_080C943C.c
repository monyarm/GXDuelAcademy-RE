#include "global.h"
#include "structs/TimedDuelScreen.h"

typedef struct {
    u8 unk[0xD];
    u8 b0 : 2;
    u8 idx : 3;
    u8 b1 : 3;
} TimedDuelScreen_t;

extern TimedDuelScreen_t TimedDuelScreen_ asm("TimedDuelScreen");
extern u32 D_097F3540[];
s32 CallFunctionBxR0(void *);

s32 F_080C943C(void) {
    if (D_097F3540[TimedDuelScreen_.idx] != 0) {
        if ((CallFunctionBxR0((void *)D_097F3540[TimedDuelScreen_.idx]) << 16) != 0) {
            TimedDuelScreen_.idx++;
        }
        return 0;
    }
    return 1;
}
