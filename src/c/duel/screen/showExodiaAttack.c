#include "global.h"
#include "structs/SpecialWin.h"

extern const u8 fx_exodia_attack_1[];
extern const u8 fx_exodia_attack_2[];
u32 ShowExodiaPicture(u32, u32, u32, const void *src, u32, u32);
u32 SwapExodiaPicture(u32, u32, const void *src, u32, u32);

/* the charge scrolls by, then the two pictures of the attack take turns until all is white; 1 at the end */
u16 ShowExodiaAttack(void) {
    switch (SpecialWinScreen.substep) {
        case 0:
            if (SpecialWinScreen.frames++ > 1u) {
                REG_DISPCNT &= ~DISPCNT_BG2;
                REG_BG3CNT =
                    BGCNT_PRIO(1) | BGCNT_CHARBASE(0) | BGCNT_SCREENBASE(27) | BGCNT_8BPP | BGCNT_REG_64x32;
                NEXT_SUBSTEP();
            }
            return 0;
        case 1:
            if (SpecialWinScreen.frames++ > 1u) {
                REG_BG0HOFS = 256;
                NEXT_SUBSTEP();
            }
            return 0;
        case 2:
            if (SpecialWinScreen.frames++ > 1u) {
                NEXT_SUBSTEP();
            }
            return 0;
        case 3:
            ShowExodiaPicture(0, 0, 2, fx_exodia_attack_1, 0, 27);
            REG_BG0HOFS = 0;
            SpecialWinScreen.substep++;
            return 0;
        case 4:
            if (SpecialWinScreen.frames++ > 5u) {
                ShowExodiaPicture(0, 0, 2, fx_exodia_attack_2, 0, 30);
                NEXT_SUBSTEP();
                REG_BLDCNT = BLDCNT_WHITE | BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDY = 0;
            }
            return 0;
        case 5:
            if (SpecialWinScreen.frames % 8 == 7) {
                if (SpecialWinScreen.frames % 16 == 15) {
                    SwapExodiaPicture(0, 2, fx_exodia_attack_2, 0, 30);
                    REG_BG0VOFS = SpecialWinScreen.frames % 32 == 31 ? 254 : 2;
                } else {
                    SwapExodiaPicture(0, 2, fx_exodia_attack_1, 0, 27);
                    REG_BG0VOFS = 0;
                }
            }
            if ((SpecialWinScreen.frames + 4) / 8 % 2 == 1) REG_BLDY = 31;
            else if (SpecialWinScreen.frames > 49u) REG_BLDY = (SpecialWinScreen.frames - 50) / 2;
            else REG_BLDY = 0;
            if (SpecialWinScreen.frames % 2 == 1) {
                REG_BG0HOFS = SpecialWinScreen.frames / 2;
                REG_BG3HOFS = SpecialWinScreen.frames / 2;
            }
            SpecialWinScreen.frames++;
            if (SpecialWinScreen.frames > 111u) {
                NEXT_SUBSTEP();
            }
            return 0;
    }
    return 1;
}
