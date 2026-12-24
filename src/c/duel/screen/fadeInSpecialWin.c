#include "global.h"
#include "structs/SpecialWin.h"

u16 FadeIn(u32);
u16 FadeInFromWhite(u32);

s32 FadeInSpecialWin(void) {
    switch ((s32)SpecialWinScreen.kind) {
        case WIN_EXODIA:
            break;
        case WIN_DESTINY_BOARD:
            return FadeIn(1);
        case WIN_FINAL_COUNTDOWN:
            return FadeInFromWhite(1);
    }
    return 1;
}
