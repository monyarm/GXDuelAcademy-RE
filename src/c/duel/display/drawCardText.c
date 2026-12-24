#include "global.h"
#include "game/card_text.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

void F_080E30D8(u32 position, u32 shape, u16 tile);

/* draws the window with the text of a card */
void DrawCardText(u16 blended) {
    u16 mode = blended ? OBJ_ATTR0_BLEND : 0;
    s32 row, i, j;

    F_080E30D8(SCREEN_POSITION(16, 32), mode | OBJ_64x64, 192);
    F_080E30D8(SCREEN_POSITION(80, 32), mode | OBJ_16x32, 200);
    F_080E30D8(SCREEN_POSITION(80, 64), mode | OBJ_16x32, 264);
    F_080E30D8(SCREEN_POSITION(16, 96), mode | OBJ_32x16, 320);
    F_080E30D8(SCREEN_POSITION(48, 96), mode | OBJ_32x16, 324);
    F_080E30D8(SCREEN_POSITION(80, 96), mode | OBJ_16x16, 328);
    row = DuelFieldState.text_row;
    for (i = 0; i < (DuelFieldState.text_lines > CARD_TEXT_ROWS ? CARD_TEXT_ROWS : DuelFieldState.text_lines);
         i++) {
        for (j = 0; j < 4; j++) {
            s32 y = DuelFieldState.text_scroll + 16;

            AddOamEntry((104 + j * 32) | (y + i * 8) << 16, mode | OBJ_32x8,
                        (u16)(row * CARD_TEXT_ROW_TILES + (j * 4 + CARD_TEXT_TILE)) | OBJ_TILE(0, 0, 7));
        }
        if (++row == CARD_TEXT_ROWS) row = 0;
    }
}
