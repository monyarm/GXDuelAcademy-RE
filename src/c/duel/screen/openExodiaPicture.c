#include "global.h"
#include "game/picture_8bpp.h"
#include "structs/SpecialWin.h"

extern const u16 sine_table[];
extern const u8 scene_exodia_blast[];
s32 FadeInFromWhite(s32 speed);
void BgResetOffsets(void);

/* the picture of Exodia opens from the middle, swings and gives way to the blast; 1 at the end */
u16 OpenExodiaPicture(void) {
    switch (SpecialWinScreen.substep) {
        case 0:
            REG_WIN0V =
                WINDOW_RANGE_BYTES(SpecialWinScreen.frames / 2, (u8)(160 - SpecialWinScreen.frames / 2));
            if (SpecialWinScreen.frames++ > 16u) {
                NEXT_SUBSTEP();
            }
            return 0;
        case 1: {
            s32 y = sine_table[SpecialWinScreen.frames * 16 / 56] * 40 / 256;
            if ((u16)(SpecialWinScreen.frames % 3u) == 0) FadeInFromWhite(1);
            REG_BG0HOFS = SpecialWinScreen.frames / 2;
            REG_BG0VOFS = y;
            if (SpecialWinScreen.frames++ > 111u) {
                NEXT_SUBSTEP();
            }
            return 0;
        }
        case 2:
            if (SpecialWinScreen.frames++ > 31u) {
                NEXT_SUBSTEP();
            }
            return 0;
        case 3:
            SwapInPicture8bpp(0, 0, 2, scene_exodia_blast, 0, 30);
            BgResetOffsets();
            SpecialWinScreen.substep++;
            return 0;
    }
    return 1;
}
