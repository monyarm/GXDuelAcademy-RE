#include "global.h"
#include "structs/SpecialWin.h"

extern const u16 sine_table[];
extern const u8 scene_exodia_blast[];
s32 FadeInFromWhite(s32 speed);
void F_08083080(u32, u32, u32, const void *scene, u32, u32);
void BgResetOffsets(void);

/* the picture of Exodia opens from the middle, swings and gives way to the blast; 1 at the end */
u16 OpenExodiaPicture(void) {
    switch (SpecialWinScreen.substep) {
        case 0:
            REG_WIN0V = (u8)(160 - SpecialWinScreen.frames / 2) | (SpecialWinScreen.frames / 2) << 8;
            if (SpecialWinScreen.frames++ > 16u) {
                SpecialWinScreen.frames = 0;
                SpecialWinScreen.substep++;
            }
            return 0;
        case 1: {
            s32 y = sine_table[SpecialWinScreen.frames * 16 / 56] * 40 / 256;
            if ((u16)(SpecialWinScreen.frames % 3u) == 0) FadeInFromWhite(1);
            REG_BG0HOFS = SpecialWinScreen.frames / 2;
            REG_BG0VOFS = y;
            if (SpecialWinScreen.frames++ > 111u) {
                SpecialWinScreen.frames = 0;
                SpecialWinScreen.substep++;
            }
            return 0;
        }
        case 2:
            if (SpecialWinScreen.frames++ > 31u) {
                SpecialWinScreen.frames = 0;
                SpecialWinScreen.substep++;
            }
            return 0;
        case 3:
            F_08083080(0, 0, 2, scene_exodia_blast, 0, 30);
            BgResetOffsets();
            SpecialWinScreen.substep++;
            return 0;
    }
    return 1;
}
