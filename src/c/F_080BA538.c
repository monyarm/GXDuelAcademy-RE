#include "global.h"
#include "structs/TextState.h"
#include "structs/Tutorial.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"
extern const u8 ui_duel_number_glyphs_pal_token[];

void F_080BA538(void) {
    FastClearMemory((u8 *)&VRAM + 0x1800, 0x800);
    REG_BG1CNT = 0x304;
    REG_DISPCNT |= 0x200;
    REG_BG1HOFS = 0;
    REG_BG1VOFS = 0;
    InitTextCanvasWrap(18, 8, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    LoadDataInWordChuncks((u8 *)&PLTT + 0x1E0, ui_duel_number_glyphs_pal_token, 32);
    Tutorial.unk_2_14 = 0;
    Tutorial.unk_2_15 = 0;
    Tutorial.unk_4_0 = 0;
    Tutorial.text_end = 0;
    Tutorial.unk_A_0 = 15;
}
