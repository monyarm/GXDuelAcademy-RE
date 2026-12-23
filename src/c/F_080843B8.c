#include "global.h"

u16 FadeIn(u32);
u16 FadeInFromWhite(u32);

extern struct
{
    u8 unk_0_0:4;
    u8 unk_0_4:4;
    u8 unk_1[4];
} SpecialWinScreen;

s32 F_080843B8(void) {
    switch (SpecialWinScreen.unk_0_0) {
        case 0:
            break;
        case 1:
            return FadeIn(1);
        case 2:
            return FadeInFromWhite(1);
    }
    return 1;
}
