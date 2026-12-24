#include "global.h"
#include "structs/PdaScreen.h"
#include "structs/TextState.h"
#include "strings/system_string.h"

void InitTextCanvasWrap(u32 width, u32 height, u32 palette, u32 line_gap);
void DrawCenteredText(s32 x, s32 width, s32 y, const char *text, u32 color, u32 shadow);
void DrawText(s32 x, s32 y, s32 color, const char *text);
void CopyTextToBg(void *dst, u16 background);
void F_080C4BA4(void);

/* the title and the explanation of the chosen entry of the Link page */
void DrawPdaLinkText(void) {
    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
    switch (PdaScreen.link_entry) {
        case 1:
            DrawCenteredText(0, 44, 2, ui_link_battle, 8, 7);
#ifdef REGION_JP
            TextState.large = 0;
#else
            TextState.large = 1;
#endif
            DrawText(4, 20, 8, str_duel_against_another_gba_via_game_link_c);
            break;
        case 0:
            DrawCenteredText(0, 44, 2, str_trade_card, 8, 7);
#ifdef REGION_JP
            TextState.large = 0;
#else
            TextState.large = 1;
#endif
            DrawText(4, 20, 8, str_trade_cards_with_another_gba_via_game_li);
            break;
    }
    CopyTextToBg((u8 *)&VRAM + 0xA940, 0);
    TextState.pixels_4bpp = 0;
    F_080C4BA4();
}
