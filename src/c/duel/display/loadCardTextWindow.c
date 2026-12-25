#include "global.h"
#include "sheets.h"
#include "game/card.h"
#include "game/card_text.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/TextState.h"

extern const u8 ui_system_debug_font_pal[], card_descriptions[];
extern const u32 card_desc_offsets_lookup[];
void BlitCardSpriteDirect(u16 card, u16 tile, u8 palette);
void RenderCardSpriteToVram(u16 token, u16 tile, u8 palette);
void FormatSpecialSummonDescription(u32 token, char *out);

/* the picture of a card or Token and the first lines of its text, for ShowCardText */
void LoadCardTextWindow(u8 location) {
    char text[256];
    s32 is_token = 0;
    u16 card;
    s32 rows;

    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) is_token = 1;
    card = LOCATION_CARD(location).card;
    if (!is_token) {
        BlitCardSpriteDirect(card, 384, 11);
        FastClearMemory(CARD_TEXT_ROW(0), 512);
        TextState.large = 1;
        TextState.pixels_4bpp = 1;
        InitTextCanvasWrap(16, 64, 1, 2);
        DrawText(2, 0, TEXT_WHITE, card_descriptions + card_desc_offsets_lookup[card]);
        TextState.pixels_4bpp = 0;
    } else {
        RenderCardSpriteToVram(card, 384, 11);
        FastClearMemory(CARD_TEXT_ROW(0), 512);
        TextState.large = 1;
        TextState.pixels_4bpp = 1;
        InitTextCanvasWrap(16, 64, 1, 2);
        FormatSpecialSummonDescription(card, text);
        DrawText(2, 0, TEXT_WHITE, text);
        TextState.pixels_4bpp = 0;
    }
    DuelFieldState.text_lines = TextState.bottom;
    DuelFieldState.text_scroll = 0;
    DuelFieldState.text_top = 0;
    DuelFieldState.text_row = 0;
    rows = DuelFieldState.text_lines / 8;
    if (DuelFieldState.text_lines % 8) rows++;
    BlitTilesToVram(CARD_TEXT_ROW(1), 0, rows > 13 ? 13 : rows);
    LOAD_PALETTES(OBJ_PALETTE(7), ui_system_debug_font_pal, 1);
    DuelFieldState.text_lines = rows + 1;
}
