#include "global.h"
#include "structs/TextState.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/text.h"
extern const u8 ui_duel_number_glyphs_pal_token[];
struct R
{
    u8 p[3];
    u8 a:6;
    u8 b:1;
    u8 c:1;
    u8 d:1;
    u8 d1:7;
    u8 q;
    u16 e;
    u16 f;
    u8 g:4;
};
extern struct R UnkRam_02028250;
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
    UnkRam_02028250.b = 0;
    UnkRam_02028250.c = 0;
    UnkRam_02028250.d = 0;
    UnkRam_02028250.e = 0;
    UnkRam_02028250.g = 15;
}
