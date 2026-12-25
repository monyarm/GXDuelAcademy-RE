#include "global.h"
#include "game/gfx.h"
#include "game/picture_8bpp.h"
#include "structs/SpecialWin.h"

extern const u8 scene_exodia_hand[], scene_exodia_charge[], fx_exodia_sprites[], fx_exodia_sprites_pal[];
u16 SlideInExodiaHand(u16 mirrored);

/* Exodia's hands come from both sides, then he gathers his power; 1 at the end */
u16 ShowExodiaHand(void) {
    switch (SpecialWinScreen.substep) {
        case 0: {
            /* the picture shown so far, mirrored */
            u16 *from = (u16 *)((u8 *)&VRAM + 0xF000);
            u16 *to = (u16 *)((u8 *)&VRAM + 0xE83A);
            s32 row, column;

            for (row = 0; row < 20; row++) {
                u16 *next_from = from + 32;
                u16 *next_to = to + 32;
                u16 *cell = from;
                u16 *mirrored = to;

                for (column = 0; column < 30; column++) *mirrored-- = *cell++ ^ 0x400;
                from = next_from;
                to = next_to;
            }
            LoadPicture8bpp(0, 32, 516, scene_exodia_hand, 0, 28);
            SpecialWinScreen.substep++;
            return 0;
        }
        case 1:
            LoadDataInWordChuncks(&OBJ_PLTT, fx_exodia_sprites_pal, 448);
            LoadDataInWordChuncks(&OBJ_VRAM, fx_exodia_sprites, 0x8000);
            SpecialWinScreen.substep++;
            return 0;
        case 2:
            if (SlideInExodiaHand(0)) {
                SpecialWinScreen.substep++;
                REG_DISPCNT &= ~(DISPCNT_BG0 | DISPCNT_BG3);
            }
            return 0;
        case 3: {
            /* the hand is mirrored for the other side */
            u16 *left = (u16 *)((u8 *)&VRAM + 0xE000);
            u16 *right = (u16 *)((u8 *)&VRAM + 0xE03A);
            s32 row, column;

            for (row = 0; row < 20; row++) {
                for (column = 0; column < 15; column++) {
                    u16 cell = right[-column];

                    right[-column] = left[column] ^ 0x400;
                    left[column] = cell ^ 0x400;
                }
                left += 32;
                right = left + 29;
            }
            SpecialWinScreen.substep++;
            return 0;
        }
        case 4:
            if (SlideInExodiaHand(1)) {
                SpecialWinScreen.substep++;
                REG_DISPCNT |= DISPCNT_BG2;
            }
            return 0;
        case 5:
            SwapInTallPicture8bpp(0, 0, 2, scene_exodia_charge, 0, 27);
            REG_DISPCNT |= DISPCNT_BG0;
            REG_DISPCNT &= ~DISPCNT_BG3;
            SpecialWinScreen.frames = 0;
            SpecialWinScreen.substep++;
            return 0;
        case 6:
            SpecialWinScreen.substep++;
            return 0;
    }
    return 1;
}
