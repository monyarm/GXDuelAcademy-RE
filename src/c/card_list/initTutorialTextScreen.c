#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "structs/Tutorial.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"
extern const u8 ui_duel_number_glyphs_pal_token[];

void InitTutorialTextScreen(void) {
    FastClearMemory(BG_MAP(3), 0x800);
    REG_BG1CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(3);
    REG_DISPCNT |= DISPCNT_BG1;
    REG_BG1HOFS = 0;
    REG_BG1VOFS = 0;
    InitTextCanvasWrap(18, 8, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    LOAD_PALETTES(BG_PALETTE(15), ui_duel_number_glyphs_pal_token, 1);
    Tutorial.text_over = 0;
    Tutorial.page_over = 0;
    Tutorial.clear_page = 0;
    Tutorial.text_end = 0;
    Tutorial.text_color = 15;
}
