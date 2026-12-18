#include "global.h"
#include "structs/CardListScreen.h"

extern u8 BaseMemoryAddr[];
extern u8 CardListScreen_[] asm("CardListScreen");

void F_080B9598(void);
void F_080B986C(void);
s32 F_080E2634(s32 a);

s32 F_080B056C(void);

s32 F_080B19D0(void) {
    u8 v = CardListScreen_[0x1821];

    if ((v & 0x3C) != 0) {
        return (u16)((((u32)v << 26) >> 28) - 1);
    }
    return 3;
}
