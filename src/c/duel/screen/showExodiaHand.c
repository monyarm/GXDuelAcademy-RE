#include "global.h"
#include "sheets.h"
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
            u16 *from = (u16 *)BG_MAP(30);
            u16 *to = BG_MAP_CELL(29, 29, 0);
            s32 row, column;

            for (row = 0; row < SCREEN_HEIGHT / 8; row++) {
                u16 *next_from = from + 32;
                u16 *next_to = to + 32;
                u16 *cell = from;
                u16 *mirrored = to;

                for (column = 0; column < SCREEN_WIDTH / 8; column++) *mirrored-- = *cell++ ^ SCREEN_HFLIP;
                from = next_from;
                to = next_to;
            }
            LoadPicture8bpp(0, 32, 516, scene_exodia_hand, 0, 28);
            SpecialWinScreen.substep++;
            return 0;
        }
        case 1:
            LOAD_PALETTES(OBJ_PALETTE(0), fx_exodia_sprites_pal, 14);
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
            u16 *left = (u16 *)BG_MAP(28);
            u16 *right = BG_MAP_CELL(28, 29, 0);
            s32 row, column;

            for (row = 0; row < SCREEN_HEIGHT / 8; row++) {
                for (column = 0; column < SCREEN_WIDTH / 8 / 2; column++) {
                    u16 cell = right[-column];

                    right[-column] = left[column] ^ SCREEN_HFLIP;
                    left[column] = cell ^ SCREEN_HFLIP;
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
