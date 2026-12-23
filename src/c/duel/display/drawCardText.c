#include "global.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"

void F_080E30D8(u32 position, u32 shape, u16 tile);

/* draws the window with the text of a card */
void DrawCardText(u16 blended) {
    u16 mode = blended ? 0x400 : 0;
    s32 row, i, j;

    F_080E30D8(16 | 32 << 16, mode | 0xC0, 192);
    F_080E30D8(80 | 32 << 16, mode | 0x8080, 200);
    F_080E30D8(80 | 64 << 16, mode | 0x8080, 264);
    F_080E30D8(16 | 96 << 16, mode | 0x4080, 320);
    F_080E30D8(48 | 96 << 16, mode | 0x4080, 324);
    F_080E30D8(80 | 96 << 16, mode | 64, 328);
    row = DuelFieldState.text_row;
    for (i = 0; i < (DuelFieldState.text_lines > 14 ? 14 : DuelFieldState.text_lines); i++) {
        for (j = 0; j < 4; j++) {
            s32 y = DuelFieldState.text_scroll + 16;

            AddOamEntry((104 + j * 32) | (y + i * 8) << 16, mode | 0x4040,
                        (u16)(row * 16 + (j * 4 + 800)) | 0x7000);
        }
        if (++row == 14) row = 0;
    }
}
