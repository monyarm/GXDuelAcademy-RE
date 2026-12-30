#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/duel.h"
#include "game/text.h"
#include "sheets.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/ChainBanner.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

extern const u8 fx_special_win_a_pal[], ui_system_debug_font_pal[];
void CopyTextToObj(void *dst, u16 background);

#define USE_FONT(is_large)      \
    TextState.ascii = 0;        \
    TextState.large = is_large; \
    SELECT_FONT_GLYPHS()

/* a text, and `x` behind it */
#define DRAW_WORD(y, color, text, gap) \
    DrawText(x, y, color, text);       \
    x += GetTextWidth(text) + (gap)

/* loads the pictures of the chain being shown: its title and, for the last three links, a line with their number and
   player and one with the card's name */
void InitChainBanner(void) {
    s32 first, count, i, x, y;

    FastClearMemory(&ChainBanner, sizeof(ChainBanner));
    LOAD_PALETTES(OBJ_PALETTE(7), ui_system_debug_font_pal, 1);
    LOAD_PALETTES(OBJ_PALETTE(10), fx_special_win_a_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(0x15C), sprites_field_card_icon);
    InitTextCanvas(30, 2);
    USE_FONT(1);
    if (DuelState.chain_resolving) {
        LOAD_SHEET(OBJ_TILE_ADDRESS(0x1C0), fx_special_win_b);
        DrawText(2, 2, TEXT_SHADOW | TEXT_ON(TEXT_YELLOW, 8), str_chain_resolving);
    } else {
        LOAD_SHEET(OBJ_TILE_ADDRESS(0x1C0), fx_special_win_a);
        DrawText(2, 2, TEXT_SHADOW | TEXT_ON(TEXT_WHITE, 8), str_chain_activating);
    }
    CopyTextToObj(OBJ_TILE_ADDRESS(0x200), 0);

    first = 0;
    count = DuelState.chain->length;
    if (DuelState.chain->length > 3) {
        first = DuelState.chain->length - 3;
        count = 3;
    }
    for (i = 0; i < count; i++) {
        struct CardEffectArgs *link = &DuelState.chain->links[first + i];
        const char *name;

        y = 4;
        InitTextCanvasWrap(30, 4, 1, 2);
        USE_FONT(0);
        DrawText(2, 4, TEXT_WHITE, str_block);
        x = GetTextWidth(str_block) + 2;
        if (first + i + 1 > 9) x += 10;
        DrawSjisNumber(x, 4, TEXT_WHITE, first + i + 1);
        x += 15;
        if (link->player) {
            DRAW_WORD(4, TEXT_YELLOW, ui_opponent, 0);
        } else {
            DRAW_WORD(4, TEXT_YELLOW, ui_you, 0);
        }
        x += 5;
        if (link->goes_to_graveyard) {
            DRAW_WORD(y, TEXT_MAGENTA, ui_destroy, 5);
        }
        if (link->negated) {
            DRAW_WORD(y, TEXT_MAGENTA, ui_negate, 5);
        }

        x = 2;
        y += 16;
        if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES)
            name = card_names_jp + card_name_offsets_jp[LOCATION_CARD(link->location).card];
        else name = card_names + card_name_offsets_lookup[LOCATION_CARD(link->location).card];
        DrawText(x, y, TEXT_WHITE, name);
        CopyTextToObj(OBJ_TILE_ADDRESS(0x240 + i * 128), 0);
    }
    ChainBanner.level = 0;
    DuelState.unused_428_21 = 0;
    DuelFieldState.flags |= FIELD_COVERED;
    DuelFieldState.frames = 0;
}
