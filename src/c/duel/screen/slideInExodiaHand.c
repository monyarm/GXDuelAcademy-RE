#include "global.h"
#include "game/gfx.h"
#include "structs/SpecialWin.h"

void AddOamEntry8bpp(u32 position, u16 shape, u16 tile);

/* 64x128 pixels of the hand */
#define DRAW_COLUMN(from_right, from_left, y, tile)                                    \
    do {                                                                               \
        u32 x = mirrored ? from_right : from_left;                                     \
        AddOamEntry8bpp(SCREEN_POSITION(x, y), OBJ_64x64 | flip, tile);                \
        AddOamEntry8bpp(SCREEN_POSITION(x, (y) + 64), OBJ_64x64 | flip, (tile) + 128); \
    } while (0)

/* Exodia's hand shoots in from the left, or mirrored from the right; 1 when it is there */
u16 SlideInExodiaHand(u16 mirrored) {
    enum ObjShape flip = mirrored ? OBJ_FLIP_X : 0;

    switch (SpecialWinScreen.frames) {
        case 0:
            if (++SpecialWinScreen.picture_frames > 4) SpecialWinScreen.frames++;
            return 0;
        case 1:
            DRAW_COLUMN(232, 456, 88, 8);
            DRAW_COLUMN(168, 8, 88, 264);
            if (++SpecialWinScreen.picture_frames > 2) {
                SpecialWinScreen.picture_frames = 0;
                SpecialWinScreen.frames++;
            }
            return 0;
        case 2:
            DRAW_COLUMN(200, 488, 48, 0);
            DRAW_COLUMN(136, 40, 48, 8);
            DRAW_COLUMN(72, 104, 48, 264);
            if (++SpecialWinScreen.picture_frames > 2) {
                SpecialWinScreen.picture_frames = 0;
                SpecialWinScreen.frames++;
            }
            return 0;
        case 3:
            DRAW_COLUMN(176, 0, 48, 256);
            DRAW_COLUMN(120, 56, 16, 0);
            DRAW_COLUMN(56, 120, 16, 8);
            DRAW_COLUMN(504, 184, 16, 264);
            if (++SpecialWinScreen.picture_frames > 4) {
                SpecialWinScreen.picture_frames = 0;
                SpecialWinScreen.frames++;
            }
            return 0;
        case 4:
            if (SpecialWinScreen.picture_frames == 0) REG_DISPCNT |= DISPCNT_BG3;
            if (++SpecialWinScreen.picture_frames > 19) {
                SpecialWinScreen.picture_frames = 0;
                SpecialWinScreen.frames++;
            }
            return 0;
    }
    SpecialWinScreen.frames = 0;
    return 1;
}
