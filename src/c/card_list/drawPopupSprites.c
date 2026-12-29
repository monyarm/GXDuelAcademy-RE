#include "global.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

void AddBlendedOamEntry(u32 position, u16 shape, u16 tile);
void AddBlendedOamEntry8bpp(u32 position, u16 shape, u16 tile);

/* draws the box of a card list's R menu and, once it is filled, its 12 rows */
void DrawPopupSprites(void) {
    s32 x = 16;
    s32 y = 24;
    s32 i, k;

    AddBlendedOamEntry8bpp(POSITION(x, y), OBJ_64x64, OBJ_TILE(0x10, 1, 0));
    AddBlendedOamEntry8bpp(POSITION(x + 64, y), OBJ_16x32, OBJ_TILE(0x18, 1, 0));
    AddBlendedOamEntry8bpp(POSITION(x + 64, y + 32), OBJ_16x32, OBJ_TILE(0x58, 1, 0));
    AddBlendedOamEntry8bpp(POSITION(x, y + 64), OBJ_32x16, OBJ_TILE(0x90, 1, 0));
    AddBlendedOamEntry8bpp(POSITION(x + 32, y + 64), OBJ_32x16, OBJ_TILE(0x94, 1, 0));
    AddBlendedOamEntry8bpp(POSITION(x + 64, y + 64), OBJ_16x16, OBJ_TILE(0x98, 1, 0));
    if (CardListScreen.text_drawn) {
        x = 104;
        y = 16;
        for (i = 0; i < 12; i++) {
            u16 row = (CardListScreen.text_line + i) % 14;

            for (k = 0; k < 4; k++)
                AddBlendedOamEntry(POSITION(x + k * 32, y + i * 8), OBJ_32x8,
                                   OBJ_TILE((row & 1) * 16 + k * 4 + (row >> 1) * 32 + 0x160, 1, 0));
        }
    }
}
